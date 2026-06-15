// Browser chat client for the local multi-agent support UI.
// This script sends user questions to the FastAPI streaming endpoint,
// shows short live progress steps while the backend graph runs, and then
// replaces those temporary steps with the final assistant answer.

const form = document.querySelector("#chat-form");
const input = document.querySelector("#message-input");
const button = document.querySelector("#send-button");
const messages = document.querySelector("#messages");
const STEP_DISPLAY_MS = 700;
let sessionId = window.localStorage.getItem("music_support_session_id");

// Pause UI updates briefly so each streamed backend step is visible.
// This makes fast graph events feel readable instead of flickering past.
function sleep(ms) {
  return new Promise((resolve) => setTimeout(resolve, ms));
}

// Add a normal user or assistant message bubble to the chat panel.
// The returned row lets callers adjust the message later if needed.
function addMessage(role, content) {
  const row = document.createElement("div");
  row.className = `message ${role}`;
  const bubble = document.createElement("div");
  bubble.className = "bubble";
  bubble.textContent = content;
  row.appendChild(bubble);
  messages.appendChild(row);
  messages.scrollTop = messages.scrollHeight;
  return row;
}

// Create the temporary assistant bubble used while streaming is in progress.
// It also stores a small queue so progress labels appear one by one.
function addStreamingMessage() {
  const row = document.createElement("div");
  row.className = "message assistant";

  const bubble = document.createElement("div");
  bubble.className = "bubble progress-bubble";

  const progress = document.createElement("div");
  progress.className = "live-progress";
  progress.textContent = "Starting...";

  bubble.appendChild(progress);
  row.appendChild(bubble);
  messages.appendChild(row);
  messages.scrollTop = messages.scrollHeight;

  return {
    row,
    bubble,
    progress,
    queue: [],
    processing: false,
    finalEvent: null,
    done: null,
    resolveDone: null,
  };
}

// Replace the visible progress text with the latest backend step.
// A tiny class reset restarts the CSS pop animation for each step.
function showProgress(trace, label) {
  trace.progress.textContent = label;
  trace.progress.classList.remove("pulse-reset");
  void trace.progress.offsetWidth;
  trace.progress.classList.add("pulse-reset");
  messages.scrollTop = messages.scrollHeight;
}

// Convert the temporary progress bubble into the final answer bubble.
// This removes intermediate execution details from the finished chat view.
function showFinalAnswer(trace, content) {
  trace.bubble.classList.remove("progress-bubble");
  trace.bubble.classList.add("final-bubble");
  trace.bubble.textContent = content || "No final response returned.";
  messages.scrollTop = messages.scrollHeight;
}

// Queue a progress label unless it is empty or an immediate duplicate.
// The queue keeps streamed events readable even when the backend is very fast.
function enqueueProgress(trace, label) {
  if (!label) return;
  if (trace.queue[trace.queue.length - 1] === label) return;
  trace.queue.push(label);
  processProgressQueue(trace);
}

// Display queued progress labels sequentially with a short delay.
// If the final answer arrives early, it waits until visible steps finish.
async function processProgressQueue(trace) {
  if (trace.processing) return;
  trace.processing = true;

  while (trace.queue.length > 0) {
    const label = trace.queue.shift();
    showProgress(trace, label);
    await sleep(STEP_DISPLAY_MS);
  }

  trace.processing = false;

  if (trace.finalEvent) {
    const final = trace.finalEvent;
    trace.finalEvent = null;
    showFinalAnswer(trace, final.response);
    trace.resolveDone?.();
  }
}

// Store the final event and render it once any progress queue is complete.
// It also persists the session ID returned by the backend.
function finishWithFinal(trace, event) {
  updateSession(event.session_id);
  trace.finalEvent = event;
  if (!trace.processing && trace.queue.length === 0) {
    showFinalAnswer(trace, event.response);
    trace.finalEvent = null;
    trace.resolveDone?.();
  }
}

// Save the backend session ID so follow-up questions continue one thread.
// This supports verification interrupts and memory across browser messages.
function updateSession(session_id) {
  if (!session_id) return;
  sessionId = session_id;
  window.localStorage.setItem("music_support_session_id", sessionId);
}

// Send one user message to the streaming chat endpoint.
// The response is newline-delimited JSON, parsed and handled event by event.
async function streamMessage(content, trace) {
  trace.done = new Promise((resolve) => {
    trace.resolveDone = resolve;
  });

  const response = await fetch("/api/chat/stream", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ message: content, session_id: sessionId }),
  });

  if (!response.ok || !response.body) {
    const text = await response.text();
    throw new Error(text || `HTTP ${response.status}`);
  }

  const reader = response.body.getReader();
  const decoder = new TextDecoder();
  let buffer = "";

  while (true) {
    const { value, done } = await reader.read();
    if (done) break;

    buffer += decoder.decode(value, { stream: true });
    const lines = buffer.split("\n");
    buffer = lines.pop() || "";

    for (const line of lines) {
      if (!line.trim()) continue;
      const event = JSON.parse(line);
      handleStreamEvent(event, trace);
    }
  }

  if (buffer.trim()) {
    handleStreamEvent(JSON.parse(buffer), trace);
  }

  await trace.done;
}

// Route each backend stream event to the correct UI behavior.
// Session/status/step/final/error events are intentionally simple and explicit.
function handleStreamEvent(event, trace) {
  if (event.type === "session") {
    updateSession(event.session_id);
    return;
  }

  if (event.type === "status") {
    enqueueProgress(trace, event.label);
    return;
  }

  if (event.type === "step") {
    enqueueProgress(trace, event.label);
    return;
  }

  if (event.type === "final") {
    finishWithFinal(trace, event);
    return;
  }

  if (event.type === "error") {
    finishWithFinal(trace, { response: `Something went wrong: ${event.message}` });
    trace.bubble.classList.add("error");
  }
}

// Submit handler for the chat form.
// It renders the user message, starts streaming, and restores input controls.
form.addEventListener("submit", async (event) => {
  event.preventDefault();
  const content = input.value.trim();
  if (!content) return;

  addMessage("user", content);
  input.value = "";
  button.disabled = true;
  const trace = addStreamingMessage();

  try {
    await streamMessage(content, trace);
  } catch (error) {
    showFinalAnswer(trace, `Something went wrong: ${error.message}`);
    trace.bubble.classList.add("error");
  } finally {
    button.disabled = false;
    input.focus();
  }
});

// Keyboard shortcut for sending with Enter while keeping Shift+Enter for new lines.
// This gives the textarea a chat-app style interaction.
input.addEventListener("keydown", (event) => {
  if (event.key === "Enter" && !event.shiftKey) {
    event.preventDefault();
    form.requestSubmit();
  }
});

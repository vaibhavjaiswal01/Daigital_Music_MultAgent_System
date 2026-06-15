"""FastAPI server for the browser chat interface.

This module serves the static frontend, exposes normal and streaming chat APIs,
and keeps lightweight in-memory session state. The streaming endpoint powers the
UI progress messages while the LangGraph supervisor workflow runs.
"""

from __future__ import annotations

import uuid
from pathlib import Path
from typing import Any

from fastapi import FastAPI
from fastapi.responses import FileResponse, StreamingResponse
from fastapi.staticfiles import StaticFiles
from langchain_core.messages import HumanMessage
from langgraph.types import Command
from pydantic import BaseModel

from app import build_app
from streaming_feature.events import final_values_from_graph, planned_route_events, stream_graph_debug_events, to_json_line

ROOT_DIR = Path(__file__).resolve().parents[1]
FRONTEND_DIR = ROOT_DIR / "frontend"

app = FastAPI(title="Multi-Agent Music Store Support")
app.mount("/static", StaticFiles(directory=FRONTEND_DIR), name="static")

_graph = None
_store = None
_sessions: dict[str, dict[str, Any]] = {}


# Request schema for both regular and streaming chat endpoints.
# `session_id` lets the frontend continue the same LangGraph thread.
class ChatRequest(BaseModel):
    message: str
    session_id: str | None = None
    user_id: str = "1"


# Response schema for the non-streaming chat endpoint.
# The streaming endpoint sends the same final fields as an NDJSON event.
class ChatResponse(BaseModel):
    session_id: str
    response: str
    interrupted: bool = False
    messages: list[dict[str, str]] = []


# Lazily build and cache the expensive graph/model objects.
# This avoids loading the Hugging Face model until the first chat request arrives.
def get_graph():
    global _graph, _store
    if _graph is None:
        _graph, _store = build_app()
    return _graph


# Create or retrieve a browser chat session.
# Each session maps to one LangGraph thread ID for interrupt/resume support.
def get_or_create_session(session_id: str | None, user_id: str):
    resolved_session_id = session_id or str(uuid.uuid4())
    session = _sessions.setdefault(
        resolved_session_id,
        {
            "thread_id": str(uuid.uuid4()),
            "interrupted": False,
            "user_id": user_id,
        },
    )
    return resolved_session_id, session


# Build the LangGraph runtime config for a session.
# The thread ID is what lets checkpoints and interrupts resume correctly.
def build_config(session: dict[str, Any], user_id: str):
    return {
        "configurable": {
            "thread_id": session["thread_id"],
            "user_id": user_id,
        }
    }


# Convert a user message into either a new graph input or interrupt resume command.
# If the graph asked for verification, the next user message resumes the same thread.
def build_graph_input(session: dict[str, Any], message: str):
    if session.get("interrupted"):
        return Command(resume=message)
    return {"messages": [HumanMessage(content=message)]}


# Convert LangChain message objects into frontend-friendly dictionaries.
# This keeps response serialization simple and stable.
def message_to_dict(message) -> dict[str, str]:
    return {
        "type": getattr(message, "type", message.__class__.__name__),
        "name": getattr(message, "name", None) or "",
        "content": str(getattr(message, "content", "")),
    }


# Choose the final user-visible assistant response from graph state.
# Falls back to interrupt text or a generic error if no content is present.
def extract_display_response(result: dict) -> str:
    messages = result.get("messages", [])
    for message in reversed(messages):
        content = getattr(message, "content", "")
        if content:
            return str(content)
    interrupts = result.get("__interrupt__") or []
    if interrupts:
        return str(getattr(interrupts[0], "value", interrupts[0]))
    return "I could not produce a response. Please try again."


# Serve the single-page chat frontend.
# Static CSS and JS are served from the mounted `/static` path.
@app.get("/")
def index():
    return FileResponse(FRONTEND_DIR / "index.html")


# Non-streaming chat endpoint retained for compatibility and quick testing.
# The browser currently uses `/api/chat/stream` for live progress updates.
@app.post("/api/chat", response_model=ChatResponse)
def chat(request: ChatRequest):
    graph = get_graph()
    session_id, session = get_or_create_session(request.session_id, request.user_id)
    config = build_config(session, request.user_id)
    graph_input = build_graph_input(session, request.message)

    result = graph.invoke(graph_input, config=config)
    interrupted = bool(result.get("__interrupt__"))
    session["interrupted"] = interrupted

    return ChatResponse(
        session_id=session_id,
        response=extract_display_response(result),
        interrupted=interrupted,
        messages=[message_to_dict(message) for message in result.get("messages", [])],
    )


# Streaming chat endpoint used by the frontend for progress updates.
# It yields NDJSON events for session info, route hints, graph steps, and final answer.
@app.post("/api/chat/stream")
def chat_stream(request: ChatRequest):
    session_id, session = get_or_create_session(request.session_id, request.user_id)

    # Generator that streams events incrementally to the browser.
    # Errors are converted into final error events instead of breaking the HTTP stream abruptly.
    def event_stream():
        yield to_json_line({"type": "session", "session_id": session_id})
        try:
            yield to_json_line({"type": "status", "label": "Preparing backend graph and model"})
            for event in planned_route_events(request.message):
                yield to_json_line(event)

            graph = get_graph()
            config = build_config(session, request.user_id)
            graph_input = build_graph_input(session, request.message)

            for event in stream_graph_debug_events(graph, graph_input, config):
                yield to_json_line(event)

            result = final_values_from_graph(graph, config)
            interrupted = bool(result.get("__interrupt__"))
            session["interrupted"] = interrupted
            yield to_json_line(
                {
                    "type": "final",
                    "session_id": session_id,
                    "response": extract_display_response(result),
                    "interrupted": interrupted,
                    "messages": [message_to_dict(message) for message in result.get("messages", [])],
                }
            )
        except Exception as exc:
            yield to_json_line({"type": "error", "message": str(exc)})

    return StreamingResponse(
        event_stream(),
        media_type="application/x-ndjson",
        headers={"Cache-Control": "no-cache", "X-Accel-Buffering": "no"},
    )

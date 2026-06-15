"""Streaming event helpers for the chat UI.

The backend streams newline-delimited JSON to the browser. This module converts
LangGraph debug chunks and planned route hints into small UI-friendly progress
events that can be rendered while the graph is running.
"""

from __future__ import annotations

import json
from collections.abc import Iterable
from typing import Any


# Encode a single event as an NDJSON line for StreamingResponse.
# The frontend reads these lines incrementally from the fetch response body.
def to_json_line(payload: dict[str, Any]) -> str:
    """Encode one streaming event as newline-delimited JSON."""
    return json.dumps(payload, ensure_ascii=False) + "\n"


# Translate raw LangGraph node names into human-readable UI labels.
# Unknown node names still produce a useful “Running ...” fallback.
def readable_node_name(name: str) -> str:
    labels = {
        "verify_info": "Checking if customer verification is needed",
        "human_input": "Waiting for customer verification input",
        "load_memory": "Loading saved customer memory",
        "supervisor_agent": "Running supervisor agent",
        "create_memory": "Saving customer preferences",
        "music_agent": "Running music agent",
        "invoice_agents": "Running invoice agents",
        "music_assistant": "Running music agent reasoning",
        "music_tool_node": "Running music database tool",
        "agent": "Running specialist agent",
        "tools": "Running specialist database tool",
    }
    return labels.get(name, f"Running {name.replace('_', ' ')}")


# Normalize LangGraph debug chunks into a single progress event shape.
# Only task-start events are kept so the UI does not flash too many internals.
def normalize_debug_chunk(chunk: Any) -> dict[str, Any] | None:
    """Turn LangGraph debug chunks into UI-friendly progress events."""
    if isinstance(chunk, tuple) and len(chunk) == 2:
        _mode, chunk = chunk

    if not isinstance(chunk, dict):
        return None

    chunk_type = chunk.get("type")
    payload = chunk.get("payload") or {}
    node_name = payload.get("name")

    if chunk_type == "task" and node_name:
        return {
            "type": "step",
            "status": "running",
            "node": node_name,
            "label": readable_node_name(node_name),
        }

    return None


# Read the latest graph state after streaming has completed.
# This gives the final messages and interrupt status for the response payload.
def final_values_from_graph(graph, config: dict[str, Any]) -> dict[str, Any]:
    """Read the latest graph state after a streaming run finishes."""
    snapshot = graph.get_state(config)
    values = dict(getattr(snapshot, "values", {}) or {})
    interrupts = list(getattr(snapshot, "interrupts", ()) or ())
    if interrupts:
        values["__interrupt__"] = interrupts
    return values


# Execute the graph in debug-stream mode and yield UI progress events.
# Duplicate node-start events are collapsed to keep the frontend readable.
def stream_graph_debug_events(graph, graph_input, config: dict[str, Any]) -> Iterable[dict[str, Any]]:
    """Yield progress events while a LangGraph run executes."""
    seen_running: set[str] = set()
    yield {"type": "status", "label": "Starting graph run"}

    for chunk in graph.stream(graph_input, config=config, stream_mode="debug"):
        event = normalize_debug_chunk(chunk)
        if event is None:
            continue

        event_key = f"{event.get('status')}:{event.get('node')}"
        if event_key in seen_running:
            continue
        seen_running.add(event_key)
        yield event

    yield {"type": "status", "label": "Finishing response"}


# Emit high-level planned route hints from the user's request.
# This makes the supervisor path visible even when a tiny local model emits sparse debug events.
def planned_route_events(user_message: str) -> list[dict[str, Any]]:
    """Create high-level route progress events from the user request.

    These are UI progress hints that make the supervisor flow visible even when
    a small local model does not expose rich nested debug events.
    """
    text = user_message.lower()
    events = [{"type": "status", "label": "Running supervisor agent"}]

    invoice_keywords = ["invoice", "purchase", "refund", "billing", "payment", "paid"]
    music_keywords = [
        "song",
        "songs",
        "album",
        "albums",
        "artist",
        "artists",
        "singer",
        "singers",
        "music",
        "track",
        "tracks",
        "genre",
        "genres",
        "catalog",
    ]

    if any(keyword in text for keyword in invoice_keywords):
        events.append({"type": "status", "label": "Running invoice agents"})
    if any(keyword in text for keyword in music_keywords):
        events.append({"type": "status", "label": "Running music agent"})

    return events

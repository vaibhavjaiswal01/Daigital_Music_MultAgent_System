"""Application entrypoint for the supervisor multi-agent system.

This module builds the LangGraph app from reusable components: settings,
local LLM, SQLite database, memory store, and final supervisor graph.
When executed directly, it starts the FastAPI chat UI server.
"""

from __future__ import annotations

import uuid

from langchain_core.messages import HumanMessage
from langgraph.checkpoint.memory import MemorySaver
from langgraph.store.memory import InMemoryStore

from agents.llm import load_chat_model
from config.settings import load_settings
from data_access.db_connection import create_database
from monitoring.tracing import configure_tracing
from agents.supervisor_agent import build_final_graph


# Build all long-lived backend objects needed by the UI or CLI.
# Returns the compiled graph and its long-term memory store.
def build_app(sql_file: str | None = None, sqlite_file: str | None = None):
    settings = load_settings()
    configure_tracing(settings.langsmith_tracing)

    llm = load_chat_model(settings)
    db = create_database(sql_file=sql_file, sqlite_file=sqlite_file)
    checkpointer = MemorySaver()
    store = InMemoryStore()
    graph = build_final_graph(llm=llm, db=db, checkpointer=checkpointer, store=store)
    return graph, store


# Convenience helper for one-shot terminal demos or smoke tests.
# It creates a fresh thread and sends a single user question through the graph.
def run_question(question: str, user_id: str = "1", sql_file: str | None = None, sqlite_file: str | None = None):
    graph, store = build_app(sql_file=sql_file, sqlite_file=sqlite_file)
    config = {"configurable": {"thread_id": uuid.uuid4(), "user_id": user_id}}
    result = graph.invoke({"messages": [HumanMessage(content=question)]}, config=config)
    return result, store


# Launch the local chat UI server when this file is run directly.
# Uvicorn reload is enabled by default for a smoother development loop.
if __name__ == "__main__":
    import argparse

    import uvicorn

    parser = argparse.ArgumentParser(description="Start the chat UI server.")
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=8000)
    parser.add_argument("--no-reload", action="store_true", help="Disable auto-reload on code changes.")
    args = parser.parse_args()

    url = f"http://{args.host}:{args.port}"
    print(f"Starting chat UI at {url}")
    print("Open this URL in your browser to use the chat interface.")

    uvicorn.run(
        "web.server:app",
        host=args.host,
        port=args.port,
        reload=not args.no_reload,
    )

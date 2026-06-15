"""Configuration loading for the local multi-agent application.

This module centralizes environment variables into one typed Settings object.
It reads `.env`, configures model defaults, and keeps tracing disabled unless
explicitly requested for LangSmith monitoring.
"""

from __future__ import annotations

import os
from dataclasses import dataclass

from dotenv import load_dotenv


# Immutable runtime configuration used by app construction.
# Keeping it typed avoids passing raw environment variables around the codebase.
@dataclass(frozen=True)
class Settings:
    model_id: str = "Qwen/Qwen2.5-0.5B-Instruct"
    max_new_tokens: int = 256
    hf_token: str | None = None
    langsmith_tracing: bool = False


# Load settings from `.env` and process defaults in one place.
# This function is called once when the backend graph is initialized.
def load_settings() -> Settings:
    load_dotenv(dotenv_path=".env", override=True)

    # Keep local runs quiet unless the user explicitly enables tracing.
    os.environ.setdefault("LANGSMITH_TRACING", "false")
    os.environ.setdefault("LANGCHAIN_TRACING_V2", "false")

    return Settings(
        model_id=os.getenv("MODEL_ID", "Qwen/Qwen2.5-0.5B-Instruct"),
        max_new_tokens=int(os.getenv("MAX_NEW_TOKENS", "256")),
        hf_token=os.getenv("HUGGINGFACEHUB_API_TOKEN") or None,
        langsmith_tracing=os.getenv("LANGSMITH_TRACING", "false").lower() == "true",
    )

"""Tracing configuration for LangSmith/LangChain monitoring.

Local development defaults to tracing off to avoid failed API calls and noise.
When enabled from settings, this module flips the environment variables used by
LangChain and LangSmith.
"""

from __future__ import annotations

import os


# Toggle tracing environment variables for the current process.
# When disabled, any stale LangSmith API key is removed from the process env.
def configure_tracing(enabled: bool = False):
    """Configure LangSmith/LangChain tracing for local or monitored runs."""
    value = "true" if enabled else "false"
    os.environ["LANGSMITH_TRACING"] = value
    os.environ["LANGCHAIN_TRACING_V2"] = value
    if not enabled:
        os.environ.pop("LANGSMITH_API_KEY", None)

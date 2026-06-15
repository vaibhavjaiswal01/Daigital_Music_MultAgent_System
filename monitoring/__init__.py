"""Monitoring package for optional tracing configuration.

The current implementation keeps LangSmith tracing opt-in, which prevents local
runs from failing when API keys are absent or invalid.
"""

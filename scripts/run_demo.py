"""Command-line demo runner for the supervisor graph.

This script runs one question through the backend without starting the web UI.
It is useful for smoke-testing the graph, local model, and SQLite dataset from a
terminal before using the browser chat interface.
"""

from __future__ import annotations

import argparse
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))

from app import run_question


# Parse CLI arguments, run one question through the graph, and print messages.
# Optional SQL/SQLite paths let you test alternate datasets without code changes.
def main():
    parser = argparse.ArgumentParser(description="Run the supervisor multi-agent demo.")
    parser.add_argument(
        "--question",
        default=(
            "My phone number is +91 98765 43210. "
            "How much was my most recent purchase? "
            "What albums do you have by Arijit Singh?"
        ),
    )
    parser.add_argument("--user-id", default="1")
    parser.add_argument(
        "--sql-file",
        default=None,
        help="Optional SQL dump path. Defaults to data/indian_music_store.sqlite.",
    )
    parser.add_argument(
        "--sqlite-file",
        default=None,
        help="Optional SQLite DB path. Defaults to data/indian_music_store.sqlite.",
    )
    args = parser.parse_args()

    result, _store = run_question(args.question, user_id=args.user_id, sql_file=args.sql_file, sqlite_file=args.sqlite_file)
    for message in result["messages"]:
        message.pretty_print()


# Run the CLI demo only when this file is executed directly.
# Importing this module from tests or tools will not start a graph run.
if __name__ == "__main__":
    main()

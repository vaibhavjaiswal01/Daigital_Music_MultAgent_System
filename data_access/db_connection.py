"""SQLite database connection utilities for the music store dataset.

The app uses a bundled Indian music SQLite database by default. This module
loads it into an in-memory SQLite connection so LangChain SQL tools can query
quickly while keeping the on-disk dataset unchanged.
"""

from __future__ import annotations

import sqlite3
from pathlib import Path

import requests
from langchain_community.utilities.sql_database import SQLDatabase
from sqlalchemy import create_engine
from sqlalchemy.engine import Engine
from sqlalchemy.pool import StaticPool

CHINOOK_SQL_URL = (
    "https://raw.githubusercontent.com/lerocha/chinook-database/master/"
    "ChinookDatabase/DataSources/Chinook_Sqlite.sql"
)
PROJECT_ROOT = Path(__file__).resolve().parents[1]
DEFAULT_SQLITE_PATH = PROJECT_ROOT / "data" / "indian_music_store.sqlite"


# Create the SQLAlchemy engine around an in-memory SQLite database.
# Inputs allow custom SQLite/SQL files, but default to the bundled Indian dataset.
def get_engine_for_database(
    sql_file: str | Path | None = None,
    sqlite_file: str | Path | None = None,
) -> Engine:
    """Create an in-memory Chinook-compatible database and return an engine.

    Priority:
    1. Explicit `sqlite_file`
    2. Explicit `sql_file`
    3. Local `data/indian_music_store.sqlite`
    4. Download original Chinook SQL from GitHub as fallback
    """
    connection = sqlite3.connect(":memory:", check_same_thread=False)

    if sqlite_file:
        source_path = Path(sqlite_file)
        source = sqlite3.connect(source_path)
        source.backup(connection)
        source.close()
    elif sql_file:
        sql_script = Path(sql_file).read_text(encoding="utf-8")
        connection.executescript(sql_script)
    elif DEFAULT_SQLITE_PATH.exists():
        source = sqlite3.connect(DEFAULT_SQLITE_PATH)
        source.backup(connection)
        source.close()
    else:
        response = requests.get(CHINOOK_SQL_URL, timeout=30)
        response.raise_for_status()
        connection.executescript(response.text)

    return create_engine(
        "sqlite://",
        creator=lambda: connection,
        poolclass=StaticPool,
        connect_args={"check_same_thread": False},
    )


# Wrap the SQLAlchemy engine in LangChain's SQLDatabase utility.
# Agent tools depend on this wrapper for `db.run(...)` query execution.
def create_database(
    sql_file: str | Path | None = None,
    sqlite_file: str | Path | None = None,
) -> SQLDatabase:
    """Create the LangChain SQLDatabase wrapper used by agent tools."""
    return SQLDatabase(get_engine_for_database(sql_file=sql_file, sqlite_file=sqlite_file))


# Backwards-compatible aliases for older notebook/code references.
get_engine_for_chinook_db = get_engine_for_database
create_chinook_database = create_database

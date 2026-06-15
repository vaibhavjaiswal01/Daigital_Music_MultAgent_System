"""LangChain tools for Indian music catalog database queries.

The music catalog sub-agent receives these tools to search artists, albums,
songs, and genres in the SQLite database. Each tool wraps a focused SQL query
with a schema the LLM can call.
"""

from __future__ import annotations

import ast

from langchain_core.tools import tool
from langchain_community.utilities.sql_database import SQLDatabase


# Factory that binds catalog tools to the active SQLDatabase instance.
# Returning closures keeps the agent independent of global database state.
def build_music_tools(db: SQLDatabase):
    # Tool: find albums by artist name using partial matching.
    # Useful for user questions like “what albums do you have by Arijit Singh?”
    @tool
    def get_albums_by_artist(artist: str):
        """Get albums by an artist."""
        return db.run(
            """
            SELECT Album.Title, Artist.Name
            FROM Album
            JOIN Artist ON Album.ArtistId = Artist.ArtistId
            WHERE Artist.Name LIKE :artist;
            """,
            parameters={"artist": f"%{artist}%"},
            include_columns=True,
        )

    # Tool: find tracks for a specific artist using album/track joins.
    # This answers song-list requests for singers in the catalog.
    @tool
    def get_tracks_by_artist(artist: str):
        """Get songs by an artist or similar artists."""
        return db.run(
            """
            SELECT Track.Name as SongName, Artist.Name as ArtistName
            FROM Album
            LEFT JOIN Artist ON Album.ArtistId = Artist.ArtistId
            LEFT JOIN Track ON Track.AlbumId = Album.AlbumId
            WHERE Artist.Name LIKE :artist;
            """,
            parameters={"artist": f"%{artist}%"},
            include_columns=True,
        )

    # Tool: search songs by genre after resolving matching GenreIds.
    # It returns a compact list so the LLM can summarize recommendations.
    @tool
    def get_songs_by_genre(genre: str):
        """Fetch songs from the database that match a specific genre."""
        genre_ids = db.run(
            "SELECT GenreId FROM Genre WHERE Name LIKE :genre",
            parameters={"genre": f"%{genre}%"},
        )
        if not genre_ids:
            return f"No songs found for the genre: {genre}"

        genre_ids = ast.literal_eval(genre_ids)
        genre_id_list = ", ".join(str(gid[0]) for gid in genre_ids)
        if not genre_id_list:
            return f"No songs found for the genre: {genre}"

        songs = db.run(
            f"""
            SELECT Track.Name as SongName, Artist.Name as ArtistName
            FROM Track
            LEFT JOIN Album ON Track.AlbumId = Album.AlbumId
            LEFT JOIN Artist ON Album.ArtistId = Artist.ArtistId
            WHERE Track.GenreId IN ({genre_id_list})
            GROUP BY Artist.Name
            LIMIT 8;
            """,
            include_columns=True,
        )
        if not songs:
            return f"No songs found for the genre: {genre}"

        formatted_songs = ast.literal_eval(songs)
        return [
            {"Song": song["SongName"], "Artist": song["ArtistName"]}
            for song in formatted_songs
        ]

    # Tool: check whether a song title exists in the catalog.
    # Useful for exact or partial title availability questions.
    @tool
    def check_for_songs(song_title: str):
        """Check if a song exists by its name."""
        return db.run(
            "SELECT * FROM Track WHERE Name LIKE :song_title;",
            parameters={"song_title": f"%{song_title}%"},
            include_columns=True,
        )

    return [get_albums_by_artist, get_tracks_by_artist, get_songs_by_genre, check_for_songs]

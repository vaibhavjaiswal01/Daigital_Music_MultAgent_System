# Multi-Agent Music Store Support System

A modular, supervisor-style LangGraph application built from the original notebook.
It uses a local Indian music store SQLite database, a small Hugging Face model,
and three clearly named agent modules:

- `supervisor_agent`: routes user questions to the correct specialist agent.
- `music_agent`: answers artist, album, song, track, genre, and recommendation questions.
- `invoice_agents`: answer invoice, purchase, billing, and support-representative questions.

No swarm architecture is included in this repo version.

## Project Structure

```text
end_to_end/
├── agents/              # LLM loading, state, music/invoice agents, supervisor agent
├── config/              # Environment/settings loading
├── data/                # Local Indian music SQLite database and SQL dump
├── data_access/         # SQLite DB connection and identifier lookup
├── frontend/            # Vanilla HTML/CSS/JavaScript chat UI
├── memory/              # User profile and long-term memory helpers
├── monitoring/          # LangSmith tracing toggle
├── scripts/             # CLI entrypoints
├── streaming_feature/   # Streaming progress events for the chat UI
├── tests/               # Lightweight tests
├── tools/               # LangChain SQL tool factories
├── web/                 # FastAPI server and API routes
├── workflow/            # Verification and interrupt routing helpers
├── app.py               # Main local server entrypoint
├── requirements.txt
├── .env.example
└── README.md
```

## Setup

```bash
cd end_to_end
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
```

The default model is small and local:

```text
Qwen/Qwen2.5-0.5B-Instruct
```

The first run downloads the model from Hugging Face into your local cache.
For better quality, edit `.env`:

```text
MODEL_ID=Qwen/Qwen2.5-1.5B-Instruct
```

A Hugging Face token is optional for the default public Qwen model. Add one only
if you want higher rate limits or need to access a gated/private model.

## Run The Chat UI

From `end_to_end/` with the virtual environment active:

```bash
python app.py
```

Open this URL in your browser:

```text
http://127.0.0.1:8000
```

The first chat request initializes the Hugging Face model and graph, so it can
take a little while. Auto-reload is enabled by default during development. To
turn it off, run:

```bash
python app.py --no-reload
```

Try asking:

```text
My phone number is +91 98765 43210. How much was my most recent purchase? What albums do you have by Arijit Singh?
```

## Run The CLI Demo

From `end_to_end/`:

```bash
python scripts/run_demo.py
```

Or pass your own question:

```bash
python scripts/run_demo.py --question "My customer ID is 1. What was my most recent purchase? What albums do you have by Arijit Singh?"
```

## Local SQLite Data

By default, the app uses the bundled local SQLite database:

```text
data/indian_music_store.sqlite
```

You can also run with the SQL dump:

```bash
python scripts/run_demo.py --sql-file data/indian_music_store.sql
```

The database keeps the Chinook-style table structure but replaces the catalog
with Indian singers, albums, and tracks.

## Streaming Execution Trace

The chat UI uses `/api/chat/stream`, which streams newline-delimited JSON events
from the backend. Intermediate execution steps appear briefly in the UI and are
then replaced by the final assistant response.

This is both a backend and frontend feature:

- Backend: `streaming_feature/` converts LangGraph debug events into UI-friendly progress events.
- Backend: `web/server.py` exposes `/api/chat/stream` with `StreamingResponse`.
- Frontend: `frontend/app.js` consumes the stream and renders each agent/function step live.

## Notes

- LangSmith tracing is disabled by default in `.env.example`.
- This implementation avoids local-model structured-output calls for verification and memory updates because small Hugging Face models are unreliable there.
- The app uses a supervisor graph only: verification -> memory load -> supervisor_agent -> memory save.
- The frontend is vanilla HTML, CSS, and JavaScript, not React.

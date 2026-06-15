"""Long-term customer memory helpers.

This module stores lightweight user profiles in LangGraph's store. It avoids LLM
structured output by deterministically extracting music preferences from human
messages and merging them into a persistent profile.
"""

from __future__ import annotations

import re
from typing import List

from langchain_core.runnables import RunnableConfig
from langgraph.store.base import BaseStore
from pydantic import BaseModel, Field

from agents.state import AgentState


# Pydantic model for user memory stored in LangGraph's long-term store.
# Currently tracks only music preferences, but can be extended later.
class UserProfile(BaseModel):
    customer_id: str = Field(description="The customer ID of the customer")
    music_preferences: List[str] = Field(description="The music preferences of the customer")


# Convert a stored profile object into prompt-friendly text.
# The music agent receives this string as additional personalization context.
def format_user_memory(user_data) -> str:
    profile = user_data["memory"]
    if hasattr(profile, "music_preferences") and profile.music_preferences:
        return f"Music Preferences: {', '.join(profile.music_preferences)}"
    return ""


# Load a customer's saved profile from the LangGraph store into graph state.
# This node runs before the supervisor so sub-agents can use the preferences.
def load_memory(state: AgentState, config: RunnableConfig, store: BaseStore):
    user_id = str(state["customer_id"])
    existing_memory = store.get(("memory_profile", user_id), "user_memory")
    formatted_memory = ""
    if existing_memory and existing_memory.value:
        formatted_memory = format_user_memory(existing_memory.value)
    return {"loaded_memory": formatted_memory}


# Extract simple artist/singer preferences from human messages.
# Regex keeps this reliable for local models that struggle with structured output.
def extract_music_preferences_from_messages(messages) -> list[str]:
    preferences = []
    patterns = [
        r"\bI\s+like\s+([A-Z][A-Za-z0-9&' .-]+?)(?:[.?!,]|$)",
        r"\bI\s+love\s+([A-Z][A-Za-z0-9&' .-]+?)(?:[.?!,]|$)",
        r"\bby\s+(?:the\s+)?([A-Z][A-Za-z0-9&' .-]+?)(?:[.?!,]|$)",
        r"\balbums?\s+by\s+(?:the\s+)?([A-Z][A-Za-z0-9&' .-]+?)(?:[.?!,]|$)",
        r"\bsongs?\s+by\s+(?:the\s+)?([A-Z][A-Za-z0-9&' .-]+?)(?:[.?!,]|$)",
    ]

    for message in messages:
        if getattr(message, "type", "") != "human":
            continue
        content = getattr(message, "content", "") or ""
        for pattern in patterns:
            for match in re.finditer(pattern, content):
                value = match.group(1).strip().rstrip(".,;:?!")
                if value and value.lower() not in {"my most recent purchase", "customer request"}:
                    preferences.append(value)

    seen = set()
    unique_preferences = []
    for pref in preferences:
        key = pref.lower()
        if key not in seen:
            seen.add(key)
            unique_preferences.append(pref)
    return unique_preferences


# Persist updated customer music preferences after the supervisor finishes.
# Existing preferences are merged with new preferences without duplicates.
def create_memory(state: AgentState, config: RunnableConfig, store: BaseStore):
    user_id = str(state["customer_id"])
    namespace = ("memory_profile", user_id)
    key = "user_memory"

    existing_memory = store.get(namespace, key)
    existing_preferences = []
    if existing_memory and existing_memory.value:
        existing_profile = existing_memory.value.get("memory")
        existing_preferences = list(getattr(existing_profile, "music_preferences", []) or [])

    new_preferences = extract_music_preferences_from_messages(state["messages"])

    merged_preferences = []
    seen = set()
    for pref in existing_preferences + new_preferences:
        pref = pref.strip()
        if pref and pref.lower() not in seen:
            seen.add(pref.lower())
            merged_preferences.append(pref)

    updated_memory = UserProfile(customer_id=user_id, music_preferences=merged_preferences)
    store.put(namespace, key, {"memory": updated_memory})

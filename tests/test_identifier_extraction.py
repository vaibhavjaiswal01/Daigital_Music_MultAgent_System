"""Lightweight tests for deterministic extraction helpers.

These tests cover the non-LLM pieces that should remain stable: customer ID
parsing, phone parsing, and music preference extraction from user messages.
"""

from data_access.identifiers import extract_identifier
from langchain_core.messages import HumanMessage
from memory.profile import extract_music_preferences_from_messages


# Verify explicit customer ID text is parsed into the numeric identifier.
def test_extract_identifier_customer_id():
    assert extract_identifier("My customer ID is 1.") == "1"


# Verify Indian phone number text keeps the full phone and strips punctuation.
def test_extract_identifier_phone():
    assert extract_identifier("My phone number is +91 98765 43210.") == "+91 98765 43210"


# Verify artist preference extraction from a catalog-style question.
def test_extract_music_preference():
    messages = [HumanMessage(content="What albums do you have by Arijit Singh?")]
    assert extract_music_preferences_from_messages(messages) == ["Arijit Singh"]

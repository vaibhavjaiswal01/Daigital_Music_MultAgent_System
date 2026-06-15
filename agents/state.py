"""Shared LangGraph state schema for the supervisor workflow.

Every graph node reads and writes this state object. It carries the current
customer identity, conversation messages, loaded memory, and LangGraph's managed
remaining-step counter.
"""

from __future__ import annotations

from typing import Annotated

from langgraph.graph.message import AnyMessage, add_messages
from langgraph.managed.is_last_step import RemainingSteps
from typing_extensions import TypedDict


# Defines the shared state object passed between all LangGraph nodes.
# `add_messages` appends messages instead of overwriting conversation history.
class AgentState(TypedDict, total=False):
    customer_id: int | str
    messages: Annotated[list[AnyMessage], add_messages]
    loaded_memory: str
    remaining_steps: RemainingSteps

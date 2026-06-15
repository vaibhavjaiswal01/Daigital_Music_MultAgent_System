"""Music agent builder.

This module creates a custom ReAct-style LangGraph agent for public catalog
questions. The agent reasons with the LLM, calls music database tools when
needed, and loops until it can provide a final catalog answer.
"""

from __future__ import annotations

from langchain_core.messages import SystemMessage
from langchain_core.runnables import RunnableConfig
from langgraph.graph import END, START, StateGraph
from langgraph.prebuilt import ToolNode

from agents.state import AgentState


# Build the music assistant's system prompt, optionally injecting saved memory.
# The prompt scopes this agent to artists, albums, songs, genres, and recommendations.
def generate_music_assistant_prompt(memory: str = "None") -> str:
    return f"""
You are a music catalog assistant for a digital music store.
Use the available tools to answer questions about artists, albums, songs, tracks, and genres.
If catalog data is unavailable, say so clearly.
Use saved preferences when useful.
Prior saved user preferences: {memory}
"""


# Assemble the custom music catalog ReAct graph.
# It alternates between LLM reasoning and tool execution until no tool call remains.
def build_music_agent(llm, music_tools, checkpointer, store):
    llm_with_tools = llm.bind_tools(music_tools)
    music_tool_node = ToolNode(music_tools)

    # Reasoning node: asks the LLM whether to answer or call a music tool.
    # It includes loaded long-term preferences when available.
    def music_assistant(state: AgentState, config: RunnableConfig):
        memory = state.get("loaded_memory", "None")
        response = llm_with_tools.invoke(
            [SystemMessage(generate_music_assistant_prompt(memory))] + state["messages"]
        )
        return {"messages": [response]}

    # Routing helper: continue to tools only when the LLM emitted tool calls.
    # Otherwise the sub-agent has produced its final answer.
    def should_continue(state: AgentState, config: RunnableConfig):
        last_message = state["messages"][-1]
        return "continue" if getattr(last_message, "tool_calls", None) else "end"

    workflow = StateGraph(AgentState)
    workflow.add_node("music_assistant", music_assistant)
    workflow.add_node("music_tool_node", music_tool_node)
    workflow.add_edge(START, "music_assistant")
    workflow.add_conditional_edges(
        "music_assistant",
        should_continue,
        {"continue": "music_tool_node", "end": END},
    )
    workflow.add_edge("music_tool_node", "music_assistant")

    return workflow.compile(
        name="music_agent",
        checkpointer=checkpointer,
        store=store,
    )

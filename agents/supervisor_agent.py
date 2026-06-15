"""Supervisor graph assembly for the multi-agent workflow.

This module wires the invoice and music sub-agents behind a LangGraph supervisor.
The final graph adds verification, memory loading, supervisor routing, and memory
saving around the specialist agents.
"""

from __future__ import annotations

from langgraph.graph import END, START, StateGraph
from langgraph_supervisor import create_supervisor

from agents.invoice_agents import build_invoice_agents
from agents.music_agent import build_music_agent
from agents.state import AgentState
from memory.profile import create_memory, load_memory
from tools.invoice_tools import build_invoice_tools
from tools.music_tools import build_music_tools
from workflow.verification import build_verify_info_node, human_input, should_interrupt

SUPERVISOR_PROMPT = """
You are an expert customer support supervisor for a digital music store.
Route customer questions to the correct specialist sub-agent.

Sub-agents:
1. music_agent: music catalog questions about artists, albums, songs, tracks, genres, and recommendations.
2. invoice_agents: invoice, purchase, billing, and support-representative questions.

If a request needs both agents, call the most relevant agent first, then continue until all parts are answered.
"""


# Build the central supervisor that can route to music or invoice agents.
# Tool factories are called here so each agent receives tools bound to the active DB.
def build_supervisor_agent(llm, db, checkpointer, store):
    music_tools = build_music_tools(db)
    invoice_tools = build_invoice_tools(db)

    music_agent = build_music_agent(
        llm=llm,
        music_tools=music_tools,
        checkpointer=checkpointer,
        store=store,
    )
    invoice_agents = build_invoice_agents(
        llm=llm,
        invoice_tools=invoice_tools,
        checkpointer=checkpointer,
        store=store,
    )

    workflow = create_supervisor(
        agents=[invoice_agents, music_agent],
        output_mode="last_message",
        model=llm,
        prompt=SUPERVISOR_PROMPT,
        state_schema=AgentState,
    )
    return workflow.compile(name="supervisor_agent", checkpointer=checkpointer, store=store)


# Build the complete application graph used by CLI and web UI.
# The flow is verification -> memory load -> supervisor_agent -> memory save.
def build_final_graph(llm, db, checkpointer, store):
    supervisor_agent = build_supervisor_agent(llm=llm, db=db, checkpointer=checkpointer, store=store)
    verify_info = build_verify_info_node(db=db, llm=llm)

    graph = StateGraph(AgentState)
    graph.add_node("verify_info", verify_info)
    graph.add_node("human_input", human_input)
    graph.add_node("load_memory", load_memory)
    graph.add_node("supervisor_agent", supervisor_agent)
    graph.add_node("create_memory", create_memory)

    graph.add_edge(START, "verify_info")
    graph.add_conditional_edges(
        "verify_info",
        should_interrupt,
        {"continue": "load_memory", "interrupt": "human_input"},
    )
    graph.add_edge("human_input", "verify_info")
    graph.add_edge("load_memory", "supervisor_agent")
    graph.add_edge("supervisor_agent", "create_memory")
    graph.add_edge("create_memory", END)

    return graph.compile(name="multi_agent_supervisor_agent", checkpointer=checkpointer, store=store)

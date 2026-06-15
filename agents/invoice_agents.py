"""Invoice agent builder.

This sub-agent specializes in customer invoices, purchases, billing, and support
representative lookups. It is created with LangGraph's prebuilt ReAct agent and
is routed to by the supervisor when invoice data is needed.
"""

from __future__ import annotations

from langgraph.prebuilt import create_react_agent

from agents.state import AgentState

INVOICE_SUBAGENT_PROMPT = """
You are an invoice information sub-agent for a digital music store.
Only answer invoice, purchase, billing, and support-representative questions.
Use the available tools to retrieve invoice details from the Indian music store database.
If the information cannot be retrieved, say so and ask for clarification.
"""


# Create the ReAct invoice specialist with invoice-specific database tools.
# The supervisor calls this agent for account purchase/billing questions.
def build_invoice_agents(llm, invoice_tools, checkpointer, store):
    return create_react_agent(
        llm,
        tools=invoice_tools,
        name="invoice_agents",
        prompt=INVOICE_SUBAGENT_PROMPT,
        state_schema=AgentState,
        checkpointer=checkpointer,
        store=store,
    )

"""Customer verification nodes for the LangGraph workflow.

Account-specific requests require a customer ID, email, or phone number before
invoice data is accessed. Public music catalog questions are allowed through as
a guest so users can browse music without identity checks.
"""

from __future__ import annotations

from langchain_core.messages import HumanMessage, SystemMessage
from langchain_core.runnables import RunnableConfig
from langgraph.types import interrupt

from agents.state import AgentState
from data_access.identifiers import extract_identifier, get_customer_id_from_identifier

ACCOUNT_SPECIFIC_KEYWORDS = {
    "invoice",
    "purchase",
    "purchases",
    "refund",
    "billing",
    "bill",
    "payment",
    "paid",
    "my account",
    "my order",
    "my most recent",
    "customer id",
    "phone number",
    "email",
}


# Decide whether a request needs account verification before continuing.
# Catalog-only questions can proceed as guest, while purchases/invoices cannot.
def requires_customer_verification(text: str) -> bool:
    """Return True when a request needs customer-specific private/account data."""
    lowered = text.lower()
    return any(keyword in lowered for keyword in ACCOUNT_SPECIFIC_KEYWORDS)


# Build the verification node with access to the active DB and LLM.
# The returned node updates customer_id or asks for missing verification info.
def build_verify_info_node(db, llm):
    # LangGraph node that verifies identity or lets public catalog requests through.
    # It uses deterministic extraction for reliability with small local models.
    def verify_info(state: AgentState, config: RunnableConfig):
        if state.get("customer_id") is not None:
            return None

        system_instructions = """
You are a music store support agent. Before resolving account-specific issues,
you must verify the customer with a customer ID, email, or phone number.
If the customer has not provided one, ask for it.
If the identifier cannot be found, ask them to revise it.
"""

        user_input = state["messages"][-1]
        user_text = user_input.content if hasattr(user_input, "content") else str(user_input)
        identifier = extract_identifier(user_text)
        customer_id = get_customer_id_from_identifier(db, identifier) if identifier else None

        if customer_id is not None:
            original_request = user_text
            for message in state["messages"]:
                content = getattr(message, "content", "")
                if getattr(message, "type", "") == "human" and content and not extract_identifier(content):
                    original_request = content
                    break

            handoff_message = HumanMessage(
                content=(
                    f"Customer verified with customer id {customer_id}. "
                    f"Continue answering this customer request: {original_request}"
                )
            )
            return {"customer_id": customer_id, "messages": [handoff_message]}

        if not requires_customer_verification(user_text):
            # Public catalog questions do not need identity verification.
            return {"customer_id": "guest", "messages": [HumanMessage(content=user_text)]}

        response = llm.invoke([SystemMessage(content=system_instructions)] + state["messages"])
        return {"messages": [response]}

    return verify_info


# Interrupt node that waits for the user to provide account information.
# The web/CLI resumes this node with Command(resume=...).
def human_input(state: AgentState, config: RunnableConfig):
    user_input = interrupt("Please provide your customer ID, email, or phone number.")
    return {"messages": [HumanMessage(content=user_input)]}


# Conditional edge helper after verification.
# Continue only when customer_id is set, otherwise route to the interrupt node.
def should_interrupt(state: AgentState, config: RunnableConfig):
    return "continue" if state.get("customer_id") is not None else "interrupt"

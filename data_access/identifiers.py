"""Customer identifier extraction and lookup helpers.

These helpers keep identity verification deterministic instead of relying on a
small local LLM for structured extraction. They parse IDs, phone numbers, and
emails, then resolve them against the Customer table.
"""

from __future__ import annotations

import ast
import re
from typing import Optional

from langchain_community.utilities.sql_database import SQLDatabase


# Parse a likely customer identifier out of free-form text.
# Supports email, Indian/international phone formats, and phrases like customer ID is 1.
def extract_identifier(text: str) -> str:
    """Extract a customer ID, email, or phone number from free-form text."""
    email_match = re.search(r"[\w\.-]+@[\w\.-]+\.\w+", text)
    if email_match:
        return email_match.group(0).rstrip(".,;:")

    phone_match = re.search(r"\+\d[\d\s().-]+", text)
    if phone_match:
        return phone_match.group(0).strip().rstrip(".,;:")

    customer_id_match = re.search(
        r"\bcustomer\s*(?:id)?\s*(?:is|:)?\s*(\d+)\b",
        text,
        re.I,
    )
    if customer_id_match:
        return customer_id_match.group(1)

    return ""


# Resolve the extracted identifier to a CustomerId using the SQLite database.
# Numeric IDs are accepted directly; email and phone values are looked up.
def get_customer_id_from_identifier(db: SQLDatabase, identifier: str) -> Optional[int]:
    """Resolve a customer identifier to a CustomerId."""
    if not identifier:
        return None

    identifier = identifier.strip()
    if identifier.isdigit():
        return int(identifier)

    if identifier.startswith("+"):
        result = db.run(
            "SELECT CustomerId FROM Customer WHERE Phone = :identifier;",
            parameters={"identifier": identifier},
        )
        formatted_result = ast.literal_eval(result)
        return formatted_result[0][0] if formatted_result else None

    if "@" in identifier:
        result = db.run(
            "SELECT CustomerId FROM Customer WHERE Email = :identifier;",
            parameters={"identifier": identifier},
        )
        formatted_result = ast.literal_eval(result)
        return formatted_result[0][0] if formatted_result else None

    return None

"""LangChain tools for invoice and billing database queries.

The invoice sub-agent receives these tools to retrieve customer purchase history,
line-item pricing, and support representative information from the SQLite
Indian music store database.
"""

from __future__ import annotations

from langchain_core.tools import tool
from langchain_community.utilities.sql_database import SQLDatabase


# Factory that binds invoice tools to the active SQLDatabase instance.
# Returning closures keeps database access injectable and easy to test.
def build_invoice_tools(db: SQLDatabase):
    # Tool: list a customer's invoices in newest-first order.
    # Used for questions like “what was my most recent purchase?”
    @tool
    def get_invoices_by_customer_sorted_by_date(customer_id: str) -> list[dict]:
        """Look up all invoices for a customer using their ID, newest first."""
        return db.run(
            "SELECT * FROM Invoice WHERE CustomerId = :customer_id ORDER BY InvoiceDate DESC;",
            parameters={"customer_id": customer_id},
        )

    # Tool: inspect invoice lines by highest item price.
    # Useful when a user asks about expensive purchases or line-item costs.
    @tool
    def get_invoices_sorted_by_unit_price(customer_id: str) -> list[dict]:
        """Look up customer invoices sorted by line item unit price descending."""
        return db.run(
            """
            SELECT Invoice.*, InvoiceLine.UnitPrice
            FROM Invoice
            JOIN InvoiceLine ON Invoice.InvoiceId = InvoiceLine.InvoiceId
            WHERE Invoice.CustomerId = :customer_id
            ORDER BY InvoiceLine.UnitPrice DESC;
            """,
            parameters={"customer_id": customer_id},
        )

    # Tool: retrieve the support employee tied to a specific invoice/customer.
    # This lets the invoice agent answer “who helped me with this invoice?”
    @tool
    def get_employee_by_invoice_and_customer(invoice_id: str, customer_id: str) -> dict:
        """Return employee information associated with an invoice and customer."""
        employee_info = db.run(
            """
            SELECT Employee.FirstName, Employee.Title, Employee.Email
            FROM Employee
            JOIN Customer ON Customer.SupportRepId = Employee.EmployeeId
            JOIN Invoice ON Invoice.CustomerId = Customer.CustomerId
            WHERE Invoice.InvoiceId = :invoice_id AND Invoice.CustomerId = :customer_id;
            """,
            parameters={"invoice_id": invoice_id, "customer_id": customer_id},
            include_columns=True,
        )
        if not employee_info:
            return f"No employee found for invoice ID {invoice_id} and customer identifier {customer_id}."
        return employee_info

    return [
        get_invoices_by_customer_sorted_by_date,
        get_invoices_sorted_by_unit_price,
        get_employee_by_invoice_and_customer,
    ]

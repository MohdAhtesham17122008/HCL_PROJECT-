# Refund and Cancellation Policy

A row is treated as a refund/cancellation when Quantity is negative or InvoiceNo begins with C. Purchase aggregates include positive-quantity, non-C invoices. Refund totals are represented as positive amounts in the customer summary; net Monetary is gross purchases less refunds.

Recency represents purchasing intent: it is based on the latest valid purchase date. The SQL model falls back to the latest transaction date for customers with no valid purchase date. Customers whose refunds exceed purchases are flagged for audit.

**Review point:** Invoice-level cancellation semantics can vary by retailer. Confirm whether a C-prefixed invoice and negative quantity can describe the same event before applying this policy to another source.
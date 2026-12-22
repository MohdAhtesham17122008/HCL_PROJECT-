# Data Quality Controls

The current pipeline documents these controls:

1. Exclude rows without CustomerID from customer-level scoring.
2. Remove exact duplicate transaction rows.
3. Parse InvoiceDate into a datetime value.
4. Coerce Quantity and UnitPrice to numeric values with explicit fallback handling in the Python pipeline.
5. Calculate line revenue as Quantity multiplied by UnitPrice.
6. Separate refund/cancellation rows before purchase frequency and gross purchase aggregation.
7. Compare SQL and Python customer scores and segments.

Before production use, add source-specific checks for required columns, malformed dates, impossible prices, unexpected currencies, and duplicate business keys. The benchmark checks above do not replace source-system reconciliation.
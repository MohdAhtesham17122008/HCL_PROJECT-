# Data Dictionary

## Transaction-level fields

| Field | Meaning | RFM use |
|---|---|---|
| InvoiceNo | Invoice/order identifier | Distinct purchase count; a leading C marks cancellation |
| StockCode | Product identifier | Retained for transaction-level analysis |
| Description | Product description | Descriptive attribute |
| Quantity | Units on the invoice line | Negative values are refund signals |
| InvoiceDate | Transaction timestamp | Purchase recency and snapshot calculation |
| UnitPrice | Unit price | Used with Quantity to calculate line revenue |
| CustomerID | Customer identifier | Customer grouping key; null IDs are excluded |
| Country | Customer country | Descriptive grouping attribute |
| Revenue | Derived Quantity × UnitPrice | Gross/refund/net calculations |

## Customer-level fields

Recency is days from snapshot date to last valid purchase; Frequency is distinct valid purchase invoices; Monetary is net revenue after refunds. R, F and M scores are quintile scores from 1 to 5. Segment is the business label mapped from R and F scores.

**Important:** Validate actual column spelling and types against the input CSV before adapting this dictionary to another dataset.
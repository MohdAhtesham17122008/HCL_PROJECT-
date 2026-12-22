# Analytical Assumptions

- CustomerID is the customer-level grouping key.
- Rows with missing CustomerID are excluded from customer segmentation.
- Exact duplicate rows are treated as duplicate records.
- InvoiceNo beginning with C and negative quantities are refund/cancellation signals.
- Frequency counts distinct valid purchase invoices, not item lines.
- Recency is measured from the latest valid purchase to a snapshot one day after the maximum transaction date.
- Monetary is net of refunds.
- Quintile scores are ordinal buckets, not calibrated probabilities.
- Segment labels are descriptive business groupings, not predictions of future behavior.

Confirm these assumptions with business owners before operational deployment.
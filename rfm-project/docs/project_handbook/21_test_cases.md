# Manual Test Case Catalog

| Case | Input condition | Expected review outcome |
|---|---|---|
| Missing ID | CustomerID is null | Excluded from customer-level RFM |
| Exact duplicate | Identical transaction row repeated | Duplicate removed by cleaning step |
| Standard purchase | Positive quantity, normal invoice | Included in gross purchases and frequency |
| Negative quantity | Quantity below zero | Classified as refund row |
| Cancellation invoice | InvoiceNo begins with C | Classified as refund/cancellation |
| Full refund | Refund equals gross purchase | Net Monetary equals zero |
| Excess refund | Refund exceeds gross purchase | Refund-exceeds-purchases flag is true |
| Tied frequency | Many customers share order count | Tie behavior is documented per engine |
| Empty input | No transaction rows | Pipeline should fail clearly rather than emit misleading scores |

This catalog guides future automated tests; it is not an executed test report.
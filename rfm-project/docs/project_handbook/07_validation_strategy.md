# Validation Strategy

The repository includes a SQL model and a Python-versus-SQL validator. A robust review should inspect:

- Customer population counts in both outputs.
- R, F and M score match rates separately.
- Segment-level match rate.
- Detailed mismatch rows and the recorded variance driver.
- Refund totals and net monetary calculations for selected customers.
- Boundary customers with tied frequency, recency or monetary values.

A high overall match rate does not prove every business rule is correct. Review representative customer records against source invoices and document accepted tie behavior.
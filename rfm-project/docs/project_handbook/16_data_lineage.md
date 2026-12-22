# Data Lineage

The analytical flow is:

1. Online retail transaction CSV in data/.
2. Python ingestion and cleaning.
3. Refund/cancellation separation and customer-level aggregation.
4. Python RFM scoring and segment assignment.
5. SQLite database/reference tables for SQL validation.
6. SQL NTILE scoring and segment mapping.
7. Python-versus-SQL concordance report.
8. Segment export and visual assets consumed by Power BI.
9. Manual customer examples in the Excel validation workbook.

Rebuild derived outputs after changing source data or business rules. Do not treat generated CSVs as independent source-of-truth data.
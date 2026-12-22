# Data Refresh Runbook

1. Obtain an authorized, versioned source extract.
2. Confirm schema, date range, currency and data provenance.
3. Preserve an immutable copy of the raw extract in the approved storage location.
4. Run the Python scoring pipeline.
5. Inspect row counts, excluded IDs, duplicates, refund totals and snapshot date.
6. Run SQL/Python validation and review mismatches.
7. Regenerate the validation workbook and visual outputs.
8. Refresh Power BI and reconcile headline totals.
9. Record the source version, run date, snapshot date and reviewer.
10. Publish only approved aggregated outputs.

Do not overwrite historical results without retaining a traceable prior version.
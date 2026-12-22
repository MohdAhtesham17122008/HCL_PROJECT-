# Python Pipeline Review Notes

The Python engine uses pandas for ingestion, cleaning, aggregation and scoring, plus NumPy and plotting libraries for analysis outputs. It removes null CustomerIDs and exact duplicates, parses transaction dates, coerces numeric fields and derives line revenue.

When maintaining the script, preserve the distinction between purchase and refund rows. Review rank ordering carefully: method='first' depends on row order for ties. If stable cross-run tie allocation is required, define and document an explicit secondary key before ranking.

Keep generated files in the established data, validation and docs output locations so downstream Power BI references remain predictable.
# SQL Review Notes

The SQL implementation is organized into CTE stages: snapshot date, customer aggregates, quintile scoring and segment mapping. Window functions assign quintiles; CASE expressions map R/F pairs into business labels.

Review items when porting to another database:
- Date arithmetic and date-difference functions differ across engines.
- String concatenation syntax may differ.
- NTILE tie ordering must be explicit and deterministic.
- Numeric rounding and floating-point behavior can affect boundary comparisons.
- Confirm that the source table contains the expected columns and cleaned transaction population.

The script is described as SQLite/PostgreSQL-compatible, but syntax should be tested on the exact target engine and version.
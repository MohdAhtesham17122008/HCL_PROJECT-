# Change Control

For changes to cleaning, refund classification, snapshot logic, scoring or segment mapping:

1. State the business reason and affected metric.
2. Update Python and SQL implementations consistently.
3. Add or revise a representative test case.
4. Regenerate derived outputs from the same source version.
5. Compare customer counts, scores and segment distributions.
6. Explain material movement in the validation report.
7. Update documentation and dashboard definitions.
8. Record the change with a specific commit message.

Do not silently change segmentation thresholds in only one implementation.
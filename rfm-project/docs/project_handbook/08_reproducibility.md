# Reproducibility Guide

1. Use a supported Python environment and install packages from requirements.txt.
2. Keep the source dataset unchanged and record its provenance and checksum outside the committed dataset when possible.
3. Run python/rfm_scoring.py from the rfm-project directory.
4. Run python/verify_sql.py after the SQLite database and Python reference output exist.
5. Regenerate the validation workbook with python/generate_validation_excel.py.
6. Compare generated outputs with the committed artifacts before publishing changes.

The pipeline derives its snapshot from the maximum transaction date, so changing the source data can change all recency scores and segment assignments.
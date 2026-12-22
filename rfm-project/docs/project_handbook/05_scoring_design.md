# Quintile Scoring Design

The project assigns integer scores from 1 to 5. Higher Recency score means fewer days since purchase; higher Frequency and Monetary scores mean more orders and greater net spend.

Python uses rank(method='first') before qcut to avoid duplicate quantile-edge failures caused by tied values. SQL uses NTILE(5) and CustomerID as a deterministic secondary sort key.

The two engines can disagree at tie boundaries because Python's first-rank order follows row order while SQL uses CustomerID. The repository's validation report documents this behavior; score differences should be interpreted as tie-allocation differences, not automatically as arithmetic defects.
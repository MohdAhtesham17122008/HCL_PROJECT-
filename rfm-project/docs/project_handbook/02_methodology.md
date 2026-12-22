# RFM Methodology

## Definitions
- **Recency:** elapsed days from the analysis snapshot to the customer's latest valid purchase. Smaller values indicate more recent activity.
- **Frequency:** number of distinct purchase invoices, excluding cancellation/refund invoices.
- **Monetary:** net transaction value after refund handling.

## Snapshot
The Python pipeline uses the maximum transaction date plus one day. The SQL model independently derives the snapshot from the transaction table.

## Scoring
Each metric is divided into five ordinal groups. Recency is reversed so recent customers receive higher scores; Frequency and Monetary are ascending so larger values receive higher scores. The Python implementation uses rank plus qcut; SQL uses NTILE(5).

## Segmentation
The project maps the Recency and Frequency score pair to ten business segments. Monetary score is retained as a value dimension but does not determine the segment label.
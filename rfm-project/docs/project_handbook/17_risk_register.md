# Project Risk Register

| Risk | Impact | Mitigation |
|---|---|---|
| Missing customer identifiers | Customer-level behavior is incomplete | Quantify exclusions and disclose scope |
| Refund misclassification | Net revenue and frequency become inaccurate | Confirm source refund conventions |
| Tie-boundary score differences | SQL and Python segment counts can diverge | Document deterministic tie-break rules |
| Snapshot changes | Recency and scores shift over time | Record snapshot date with every run |
| Currency ambiguity | Revenue comparisons may be misleading | Confirm currency and conversion policy |
| Small or biased observation window | Segments may not generalize | Review coverage and cohort effects |
| Public data exposure | Customer privacy or licensing risk | Audit data provenance and row-level exports |

Reassess risks whenever the source system or scoring rules change.
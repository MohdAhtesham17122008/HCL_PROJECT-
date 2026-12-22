# Dashboard QA Checklist

- [ ] Total customer count agrees with the exported segment table.
- [ ] Net revenue agrees with the Python customer-level output.
- [ ] Gross purchases and refunds are displayed as separate measures.
- [ ] Refund rate uses DIVIDE with a zero-denominator fallback.
- [ ] Segment customer counts sum to the total under an unfiltered view.
- [ ] Segment shares respond as intended to slicers.
- [ ] Monetary values use a clearly stated currency format.
- [ ] Recency is labelled in days and Frequency in orders.
- [ ] Tooltips identify the selected segment and its key metrics.
- [ ] Visual titles and date scope communicate the dataset snapshot.
# Model Limitations

RFM compresses customer behavior into three dimensions and does not explain why a customer buys or stops buying. It does not inherently account for product margin, channel, seasonality, customer acquisition cost, inventory, campaign exposure or customer lifetime value.

Quintile scores are relative to the selected population and observation window. A customer's score can change when other customers or the date range change. Ties require a deterministic allocation rule and can create cross-engine differences.

Use RFM as a descriptive segmentation layer alongside cohort, profitability and campaign experiments rather than as a standalone decision system.
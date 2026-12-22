# Power BI Model Notes

The DAX file expects a table named rfm_segments. Its measures cover distinct customers, net revenue, gross purchases, refunds, refund rate, average RFM metrics, segment shares, actionable segment counts and a text tooltip.

Load the segment-level export as the primary analytical table and verify that CustomerID has the intended data type. Check that Monetary is net revenue and that Total_Refunds is a positive refund amount before interpreting the refund-rate measure.

Validate filter behavior for ALLSELECTED-based segment shares with slicers and cross-highlighting in the actual report.
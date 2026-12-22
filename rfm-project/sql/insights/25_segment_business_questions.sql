-- Segment-level action questions from RFM output
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT Segment,COUNT(*) AS Customers,ROUND(AVG(Recency),1) AS Avg_Recency_Days,ROUND(AVG(Frequency),1) AS Avg_Frequency,ROUND(AVG(Monetary),2) AS Avg_Net_Monetary,ROUND(SUM(Monetary),2) AS Segment_Net_Revenue FROM rfm_python_reference GROUP BY Segment ORDER BY Segment_Net_Revenue DESC;

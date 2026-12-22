-- Customer net revenue tiers
-- Run after loading the retail_transactions table used by the RFM pipeline.
WITH c AS (SELECT CustomerID, SUM(Quantity * UnitPrice) AS Net_Revenue FROM retail_transactions WHERE CustomerID IS NOT NULL GROUP BY CustomerID) SELECT CASE WHEN Net_Revenue >= 1000 THEN '1000+' WHEN Net_Revenue >= 500 THEN '500-999.99' WHEN Net_Revenue >= 100 THEN '100-499.99' WHEN Net_Revenue > 0 THEN '0-99.99' ELSE 'Non-positive' END AS Revenue_Tier, COUNT(*) AS Customers, ROUND(SUM(Net_Revenue),2) AS Tier_Revenue FROM c GROUP BY Revenue_Tier ORDER BY Tier_Revenue DESC;

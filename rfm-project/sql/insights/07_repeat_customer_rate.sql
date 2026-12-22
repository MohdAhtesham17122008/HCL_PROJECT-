-- Repeat customer share
-- Run after loading the retail_transactions table used by the RFM pipeline.
WITH c AS (SELECT CustomerID, COUNT(DISTINCT CASE WHEN Quantity > 0 AND InvoiceNo NOT LIKE 'C%' THEN InvoiceNo END) AS Orders FROM retail_transactions WHERE CustomerID IS NOT NULL GROUP BY CustomerID) SELECT COUNT(*) AS Customers, SUM(CASE WHEN Orders > 1 THEN 1 ELSE 0 END) AS Repeat_Customers, ROUND(100.0*SUM(CASE WHEN Orders > 1 THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),2) AS Repeat_Customer_Pct FROM c;

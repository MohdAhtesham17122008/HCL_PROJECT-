-- Customer distribution by country
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT Country, COUNT(DISTINCT CustomerID) AS Customers, ROUND(100.0*COUNT(DISTINCT CustomerID)/(SELECT COUNT(DISTINCT CustomerID) FROM retail_transactions WHERE CustomerID IS NOT NULL),2) AS Customer_Share_Pct FROM retail_transactions WHERE CustomerID IS NOT NULL GROUP BY Country ORDER BY Customers DESC;

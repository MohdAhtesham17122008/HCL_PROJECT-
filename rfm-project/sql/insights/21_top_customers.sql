-- Top customers by net spend
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT CustomerID,MAX(Country) AS Country,COUNT(DISTINCT CASE WHEN Quantity>0 AND InvoiceNo NOT LIKE 'C%' THEN InvoiceNo END) AS Purchase_Orders,ROUND(SUM(Quantity*UnitPrice),2) AS Net_Monetary FROM retail_transactions WHERE CustomerID IS NOT NULL GROUP BY CustomerID ORDER BY Net_Monetary DESC LIMIT 100;

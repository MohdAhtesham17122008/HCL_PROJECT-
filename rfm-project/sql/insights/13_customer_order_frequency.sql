-- Customer order frequency distribution
-- Run after loading the retail_transactions table used by the RFM pipeline.
WITH c AS (SELECT CustomerID, COUNT(DISTINCT CASE WHEN Quantity>0 AND InvoiceNo NOT LIKE 'C%' THEN InvoiceNo END) AS Orders FROM retail_transactions WHERE CustomerID IS NOT NULL GROUP BY CustomerID) SELECT Orders, COUNT(*) AS Customers FROM c GROUP BY Orders ORDER BY Orders;

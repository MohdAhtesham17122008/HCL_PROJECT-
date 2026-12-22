-- Revenue and customer reach by country
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT Country, COUNT(DISTINCT CustomerID) AS Customers, COUNT(DISTINCT InvoiceNo) AS Invoices, ROUND(SUM(Quantity * UnitPrice),2) AS Net_Revenue FROM retail_transactions WHERE CustomerID IS NOT NULL GROUP BY Country ORDER BY Net_Revenue DESC;

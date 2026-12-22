-- Monthly revenue and invoice trend
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT strftime('%Y-%m', InvoiceDate) AS Month, ROUND(SUM(Quantity * UnitPrice),2) AS Net_Revenue, COUNT(DISTINCT InvoiceNo) AS Invoice_Count, COUNT(DISTINCT CustomerID) AS Customers FROM retail_transactions WHERE CustomerID IS NOT NULL GROUP BY Month ORDER BY Month;

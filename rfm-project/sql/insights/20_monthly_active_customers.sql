-- Monthly active purchasing customers
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT strftime('%Y-%m',InvoiceDate) AS Month,COUNT(DISTINCT CustomerID) AS Active_Customers,COUNT(DISTINCT InvoiceNo) AS Purchase_Invoices FROM retail_transactions WHERE CustomerID IS NOT NULL AND Quantity>0 AND InvoiceNo NOT LIKE 'C%' GROUP BY Month ORDER BY Month;

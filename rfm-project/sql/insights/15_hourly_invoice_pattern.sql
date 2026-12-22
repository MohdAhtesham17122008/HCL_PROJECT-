-- Invoice activity by hour
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT strftime('%H',InvoiceDate) AS Hour_Of_Day, COUNT(DISTINCT InvoiceNo) AS Invoice_Count, COUNT(DISTINCT CustomerID) AS Customers FROM retail_transactions WHERE Quantity>0 AND InvoiceNo NOT LIKE 'C%' GROUP BY Hour_Of_Day ORDER BY Hour_Of_Day;

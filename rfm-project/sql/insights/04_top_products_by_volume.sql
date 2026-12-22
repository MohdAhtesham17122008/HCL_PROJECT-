-- Top products by units sold
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT StockCode, MAX(Description) AS Product, SUM(Quantity) AS Units_Sold, COUNT(DISTINCT InvoiceNo) AS Invoice_Count FROM retail_transactions WHERE Quantity > 0 AND InvoiceNo NOT LIKE 'C%' GROUP BY StockCode ORDER BY Units_Sold DESC LIMIT 20;

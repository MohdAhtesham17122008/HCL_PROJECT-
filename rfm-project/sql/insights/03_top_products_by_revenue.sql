-- Top products by net line revenue
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT StockCode, MAX(Description) AS Product, ROUND(SUM(Quantity * UnitPrice),2) AS Net_Revenue, SUM(Quantity) AS Net_Units FROM retail_transactions WHERE Quantity > 0 AND InvoiceNo NOT LIKE 'C%' GROUP BY StockCode ORDER BY Net_Revenue DESC LIMIT 20;

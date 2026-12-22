-- Product sales across countries
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT Country,StockCode,MAX(Description) AS Product, SUM(Quantity) AS Units_Sold, ROUND(SUM(Quantity*UnitPrice),2) AS Gross_Revenue FROM retail_transactions WHERE Quantity>0 AND InvoiceNo NOT LIKE 'C%' GROUP BY Country,StockCode ORDER BY Country,Gross_Revenue DESC;

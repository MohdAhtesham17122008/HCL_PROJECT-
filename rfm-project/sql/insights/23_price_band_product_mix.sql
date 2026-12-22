-- Product units by unit-price band
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT CASE WHEN UnitPrice<1 THEN 'Under 1' WHEN UnitPrice<5 THEN '1 to under 5' WHEN UnitPrice<20 THEN '5 to under 20' WHEN UnitPrice<100 THEN '20 to under 100' ELSE '100+' END AS Price_Band,COUNT(DISTINCT StockCode) AS Products,SUM(Quantity) AS Units_Sold,ROUND(SUM(Quantity*UnitPrice),2) AS Gross_Revenue FROM retail_transactions WHERE Quantity>0 AND InvoiceNo NOT LIKE 'C%' GROUP BY Price_Band ORDER BY MIN(UnitPrice);

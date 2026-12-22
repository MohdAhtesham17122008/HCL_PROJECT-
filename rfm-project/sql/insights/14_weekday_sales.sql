-- Sales by weekday
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT CASE CAST(strftime('%w',InvoiceDate) AS INTEGER) WHEN 0 THEN 'Sunday' WHEN 1 THEN 'Monday' WHEN 2 THEN 'Tuesday' WHEN 3 THEN 'Wednesday' WHEN 4 THEN 'Thursday' WHEN 5 THEN 'Friday' ELSE 'Saturday' END AS Weekday, ROUND(SUM(CASE WHEN Quantity>0 AND InvoiceNo NOT LIKE 'C%' THEN Quantity*UnitPrice ELSE 0 END),2) AS Gross_Sales, COUNT(DISTINCT InvoiceNo) AS Invoices FROM retail_transactions GROUP BY strftime('%w',InvoiceDate) ORDER BY CAST(strftime('%w',InvoiceDate) AS INTEGER);

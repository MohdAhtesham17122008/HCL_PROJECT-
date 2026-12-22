-- Monthly average units per purchase invoice
-- Run after loading the retail_transactions table used by the RFM pipeline.
WITH o AS (SELECT strftime('%Y-%m',InvoiceDate) AS Month,InvoiceNo,SUM(Quantity) AS Units FROM retail_transactions WHERE Quantity>0 AND InvoiceNo NOT LIKE 'C%' GROUP BY strftime('%Y-%m',InvoiceDate),InvoiceNo) SELECT Month,COUNT(*) AS Invoices,ROUND(AVG(Units),2) AS Avg_Units_Per_Invoice FROM o GROUP BY Month ORDER BY Month;

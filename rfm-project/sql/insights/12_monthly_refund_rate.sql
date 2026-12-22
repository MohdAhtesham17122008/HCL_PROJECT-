-- Monthly refund value ratio
-- Run after loading the retail_transactions table used by the RFM pipeline.
WITH m AS (SELECT strftime('%Y-%m',InvoiceDate) AS Month, SUM(CASE WHEN Quantity>0 AND InvoiceNo NOT LIKE 'C%' THEN Quantity*UnitPrice ELSE 0 END) AS Gross, SUM(CASE WHEN Quantity<0 OR InvoiceNo LIKE 'C%' THEN ABS(Quantity*UnitPrice) ELSE 0 END) AS Refunds FROM retail_transactions GROUP BY strftime('%Y-%m',InvoiceDate)) SELECT Month, ROUND(Gross,2) AS Gross_Purchases, ROUND(Refunds,2) AS Refund_Value, ROUND(100.0*Refunds/NULLIF(Gross,0),2) AS Refund_Rate_Pct FROM m ORDER BY Month;

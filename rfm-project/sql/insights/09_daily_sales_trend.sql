-- Daily sales trend
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT date(InvoiceDate) AS Sales_Date, ROUND(SUM(CASE WHEN Quantity > 0 AND InvoiceNo NOT LIKE 'C%' THEN Quantity*UnitPrice ELSE 0 END),2) AS Gross_Sales, COUNT(DISTINCT CASE WHEN Quantity > 0 AND InvoiceNo NOT LIKE 'C%' THEN InvoiceNo END) AS Purchase_Invoices FROM retail_transactions GROUP BY date(InvoiceDate) ORDER BY Sales_Date;

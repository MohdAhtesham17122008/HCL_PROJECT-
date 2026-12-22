-- Average order value
-- Run after loading the retail_transactions table used by the RFM pipeline.
WITH o AS (SELECT InvoiceNo, SUM(Quantity*UnitPrice) AS Order_Value FROM retail_transactions WHERE CustomerID IS NOT NULL AND Quantity > 0 AND InvoiceNo NOT LIKE 'C%' GROUP BY InvoiceNo) SELECT COUNT(*) AS Orders, ROUND(AVG(Order_Value),2) AS Average_Order_Value, ROUND(SUM(Order_Value),2) AS Gross_Order_Value FROM o;

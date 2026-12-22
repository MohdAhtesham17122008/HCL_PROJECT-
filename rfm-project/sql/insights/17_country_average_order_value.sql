-- Average order value by country
-- Run after loading the retail_transactions table used by the RFM pipeline.
WITH o AS (SELECT Country,InvoiceNo,SUM(Quantity*UnitPrice) AS Order_Value FROM retail_transactions WHERE Quantity>0 AND InvoiceNo NOT LIKE 'C%' GROUP BY Country,InvoiceNo) SELECT Country,COUNT(*) AS Orders,ROUND(AVG(Order_Value),2) AS Average_Order_Value,ROUND(SUM(Order_Value),2) AS Gross_Order_Value FROM o GROUP BY Country ORDER BY Gross_Order_Value DESC;

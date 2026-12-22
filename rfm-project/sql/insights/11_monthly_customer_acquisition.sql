-- First purchase month by customer
-- Run after loading the retail_transactions table used by the RFM pipeline.
WITH first_order AS (SELECT CustomerID, MIN(date(InvoiceDate)) AS First_Purchase_Date FROM retail_transactions WHERE CustomerID IS NOT NULL AND Quantity > 0 AND InvoiceNo NOT LIKE 'C%' GROUP BY CustomerID) SELECT strftime('%Y-%m', First_Purchase_Date) AS Cohort_Month, COUNT(*) AS New_Customers FROM first_order GROUP BY Cohort_Month ORDER BY Cohort_Month;

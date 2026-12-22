-- Customer observed purchase span
-- Run after loading the retail_transactions table used by the RFM pipeline.
WITH c AS (SELECT CustomerID,MIN(date(InvoiceDate)) AS First_Purchase,MAX(date(InvoiceDate)) AS Last_Purchase,COUNT(DISTINCT CASE WHEN Quantity>0 AND InvoiceNo NOT LIKE 'C%' THEN InvoiceNo END) AS Orders FROM retail_transactions WHERE CustomerID IS NOT NULL GROUP BY CustomerID) SELECT CustomerID,First_Purchase,Last_Purchase,CAST(julianday(Last_Purchase)-julianday(First_Purchase) AS INTEGER) AS Observed_Days,Orders FROM c ORDER BY Observed_Days DESC LIMIT 200;

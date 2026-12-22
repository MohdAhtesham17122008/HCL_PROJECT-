-- Refund and cancellation summary
-- Run after loading the retail_transactions table used by the RFM pipeline.
SELECT COUNT(*) AS Refund_Lines, COUNT(DISTINCT InvoiceNo) AS Refund_Invoices, ROUND(SUM(ABS(Quantity * UnitPrice)),2) AS Refund_Value FROM retail_transactions WHERE Quantity < 0 OR InvoiceNo LIKE 'C%';

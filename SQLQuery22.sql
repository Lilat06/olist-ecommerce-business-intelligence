USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_Payment_Rows,
    COUNT(DISTINCT order_id) AS Unique_Orders,
    SUM(payment_value) AS Total_Payment_Value,
    COUNT(DISTINCT payment_type) AS Payment_Methods
FROM dbo.FactPayments;
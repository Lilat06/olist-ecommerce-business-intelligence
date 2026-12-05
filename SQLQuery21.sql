USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Existing_Payment_Rows,
    COUNT(DISTINCT order_id) AS Unique_Orders
FROM dbo.FactPayments;



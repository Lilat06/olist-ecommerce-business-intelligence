USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Existing_Order_Records,
    COUNT(DISTINCT order_id) AS Unique_Order_IDs
FROM dbo.DimOrders;
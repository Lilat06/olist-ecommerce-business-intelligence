USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_Orders,
    COUNT(DISTINCT order_status) AS Different_Order_Statuses,
    SUM(CASE
        WHEN order_delivered_customer_date IS NULL
        THEN 1 ELSE 0
    END) AS Orders_Not_Delivered
FROM dbo.DimOrders;
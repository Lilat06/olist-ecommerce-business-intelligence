USE olist_bi_project;
GO

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
ORDER BY TABLE_NAME, ORDINAL_POSITION;

USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT customer_id) AS Unique_Customer_IDs
FROM dbo.olist_customers_dataset;

USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT order_id) AS Unique_Order_IDs
FROM dbo.olist_orders_dataset;

USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT CONCAT(order_id, '-', order_item_id)) AS Unique_Order_Items
FROM dbo.olist_order_items_dataset;

USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT CONCAT(order_id, '-', payment_sequential)) AS Unique_Payments
FROM dbo.olist_order_payments_dataset;

USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT review_id) AS Unique_Review_IDs
FROM dbo.olist_order_reviews_dataset;
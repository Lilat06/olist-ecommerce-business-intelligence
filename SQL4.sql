USE olist_bi_project;
GO

SELECT DB_NAME() AS Current_Database;

WITH CustomerOrders AS (
    SELECT
        customer_unique_id,
        COUNT(DISTINCT order_id) AS Number_Of_Orders
    FROM dbo.olist_customers_dataset AS c
    INNER JOIN dbo.olist_orders_dataset AS o
        ON c.customer_id = o.customer_id
    GROUP BY customer_unique_id
)
SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Number_Of_Orders > 1 THEN 1 ELSE 0 END)
        AS Repeat_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Number_Of_Orders > 1 THEN 1 ELSE 0 END)
        / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Repeat_Purchase_Rate
FROM CustomerOrders;
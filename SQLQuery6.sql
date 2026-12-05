WITH SellerDelivery AS (
    SELECT
        oi.seller_id,
        o.order_id,
        CASE
            WHEN o.order_delivered_customer_date >
                 o.order_estimated_delivery_date
            THEN 1
            ELSE 0
        END AS Is_Late
    FROM dbo.olist_order_items_dataset AS oi
    INNER JOIN dbo.olist_orders_dataset AS o
        ON oi.order_id = o.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
),
SellerSummary AS (
    SELECT
        seller_id,
        COUNT(DISTINCT order_id) AS Total_Orders,
        COUNT(DISTINCT CASE
            WHEN Is_Late = 1 THEN order_id
        END) AS Late_Orders
    FROM SellerDelivery
    GROUP BY seller_id
    HAVING COUNT(DISTINCT order_id) >= 30
)
SELECT TOP 10
    seller_id,
    Total_Orders,
    Late_Orders,
    CAST(
        100.0 * Late_Orders / Total_Orders
        AS DECIMAL(5,2)
    ) AS Late_Delivery_Rate
FROM SellerSummary
ORDER BY Late_Delivery_Rate DESC;
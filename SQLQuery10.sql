USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_DimSellers,
    COUNT(DISTINCT seller_id) AS Unique_Sellers
FROM dbo.DimSellers;


USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_Order_Items,
    COUNT(DISTINCT order_id) AS Unique_Orders,
    SUM(price) AS Total_Product_Value,
    SUM(freight_value) AS Total_Freight_Value
FROM dbo.olist_order_items_dataset;
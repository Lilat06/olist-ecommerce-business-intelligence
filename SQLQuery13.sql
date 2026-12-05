USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_Fact_Rows,
    COUNT(DISTINCT order_id) AS Unique_Orders,
    SUM(price) AS Total_Product_Value,
    SUM(freight_value) AS Total_Freight_Value
FROM dbo.FactOrderItems;
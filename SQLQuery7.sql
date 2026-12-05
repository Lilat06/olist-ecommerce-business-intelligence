USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_DimProducts,
    COUNT(DISTINCT product_id) AS Unique_Products,
    SUM(CASE
        WHEN product_category_name_english = 'Unknown'
        THEN 1 ELSE 0
    END) AS Unknown_Categories
FROM dbo.DimProducts;


USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Seller_Rows,
    COUNT(DISTINCT seller_id) AS Unique_Sellers
FROM dbo.olist_sellers_dataset;
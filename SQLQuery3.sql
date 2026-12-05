USE olist_bi_project;
GO

SELECT COUNT(*) AS Total_Reviews
FROM dbo.olist_order_reviews_dataset;

SELECT DB_NAME() AS Current_Database;

USE olist_bi_project;
GO

SELECT COUNT(*) AS Total_Products
FROM dbo.olist_products_dataset;

USE olist_bi_project;
GO

SELECT COUNT(*) AS Total_Geolocation
FROM dbo.olist_geolocation_dataset;

USE olist_bi_project;
GO

SELECT COUNT(*) AS Total_Category_Translations
FROM dbo.product_category_name_translation;

USE olist_bi_project;
GO

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
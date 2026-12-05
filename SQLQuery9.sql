USE olist_bi_project;
GO

INSERT INTO dbo.DimSellers (
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
)
SELECT
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
FROM dbo.olist_sellers_dataset;
GO

USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_DimSellers,
    COUNT(DISTINCT seller_id) AS Unique_Sellers
FROM dbo.DimSellers;
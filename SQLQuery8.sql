USE olist_bi_project;
GO

CREATE TABLE dbo.DimSellers (
    seller_id NVARCHAR(100) NOT NULL PRIMARY KEY,
    seller_zip_code_prefix INT,
    seller_city NVARCHAR(100),
    seller_state NVARCHAR(10)
);
GO


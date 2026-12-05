USE olist_bi_project;
GO

CREATE TABLE dbo.FactOrderItems (
    order_id NVARCHAR(100) NOT NULL,
    order_item_id INT NOT NULL,
    product_id NVARCHAR(100) NOT NULL,
    seller_id NVARCHAR(100) NOT NULL,
    shipping_limit_date DATETIME2,
    price DECIMAL(18,2),
    freight_value DECIMAL(18,2),

    CONSTRAINT PK_FactOrderItems
        PRIMARY KEY (order_id, order_item_id),

    CONSTRAINT FK_FactOrderItems_Products
        FOREIGN KEY (product_id)
        REFERENCES dbo.DimProducts(product_id),

    CONSTRAINT FK_FactOrderItems_Sellers
        FOREIGN KEY (seller_id)
        REFERENCES dbo.DimSellers(seller_id)
);
GO
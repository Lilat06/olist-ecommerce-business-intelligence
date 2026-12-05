USE olist_bi_project;
GO

CREATE TABLE dbo.DimOrders (
    order_id NVARCHAR(100) NOT NULL PRIMARY KEY,
    customer_id NVARCHAR(100) NOT NULL,
    order_status NVARCHAR(50),
    order_purchase_timestamp DATETIME2,
    order_approved_at DATETIME2,
    order_delivered_carrier_date DATETIME2,
    order_delivered_customer_date DATETIME2,
    order_estimated_delivery_date DATETIME2,

    CONSTRAINT FK_DimOrders_Customers
        FOREIGN KEY (customer_id)
        REFERENCES dbo.DimCustomers(customer_id)
);
GO


USE olist_bi_project;
GO

INSERT INTO dbo.DimOrders (
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
)
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM dbo.olist_orders_dataset;
GO
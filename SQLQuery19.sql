USE olist_bi_project;
GO

CREATE TABLE dbo.FactPayments (
    order_id NVARCHAR(100) NOT NULL,
    payment_sequential INT NOT NULL,
    payment_type NVARCHAR(50),
    payment_installments INT,
    payment_value DECIMAL(18,2),

    CONSTRAINT PK_FactPayments
        PRIMARY KEY (order_id, payment_sequential),

    CONSTRAINT FK_FactPayments_Orders
        FOREIGN KEY (order_id)
        REFERENCES dbo.DimOrders(order_id)
);
GO



USE olist_bi_project;
GO

INSERT INTO dbo.FactPayments (
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
)
SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
FROM dbo.olist_order_payments_dataset;
GO
USE olist_bi_project;
GO

ALTER TABLE dbo.FactOrderItems
ADD CONSTRAINT FK_FactOrderItems_Orders
FOREIGN KEY (order_id)
REFERENCES dbo.DimOrders(order_id);
USE olist_bi_project;
GO

SELECT COUNT(*) AS Total_Customers
FROM dbo.olist_customers_dataset;

USE olist_bi_project;
GO

SELECT COUNT(*) AS Total_Orders
FROM dbo.olist_orders_dataset;

USE olist_bi_project;
GO

SELECT COUNT(*) AS Total_Order_Items
FROM dbo.olist_order_items_dataset;

USE olist_bi_project;
GO

SELECT COUNT(*) AS Total_Payments
FROM dbo.olist_order_payments_dataset;
USE olist_bi_project;
GO

SELECT COUNT(*) AS Total_Reviews
FROM dbo.olist_order_reviews_dataset;
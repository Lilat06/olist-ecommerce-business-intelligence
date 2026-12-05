USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_Review_Rows,
    COUNT(DISTINCT ReviewKey) AS Unique_Review_Keys,
    COUNT(DISTINCT review_id) AS Unique_Review_IDs,
    COUNT(DISTINCT order_id) AS Unique_Orders
FROM dbo.FactReviews;
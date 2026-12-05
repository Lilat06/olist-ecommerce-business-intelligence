USE olist_bi_project;
GO

SELECT
    review_id,
    COUNT(*) AS Number_of_Occurrences
FROM dbo.olist_order_reviews_dataset
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY Number_of_Occurrences DESC;

USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Number_of_Duplicated_Review_IDs
FROM (
    SELECT review_id
    FROM dbo.olist_order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
) AS Duplicates;

USE olist_bi_project;
GO

SELECT TOP 10
    review_id,
    COUNT(*) AS Occurrences,
    COUNT(DISTINCT order_id) AS Different_Orders
FROM dbo.olist_order_reviews_dataset
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY Occurrences DESC;

USE olist_bi_project;
GO

SELECT *
FROM dbo.olist_order_reviews_dataset
WHERE review_id IN (
    SELECT TOP 1 review_id
    FROM dbo.olist_order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
);

SELECT TOP 10
    review_id,
    order_id,
    review_score
FROM dbo.olist_order_reviews_dataset
WHERE review_id IN (
    SELECT review_id
    FROM dbo.olist_order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
)
ORDER BY review_id;
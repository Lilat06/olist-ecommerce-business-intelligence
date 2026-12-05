USE olist_bi_project;
GO

CREATE TABLE dbo.FactReviews (
    ReviewKey INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    review_id NVARCHAR(100),
    order_id NVARCHAR(100) NOT NULL,
    review_score INT,
    review_comment_title NVARCHAR(MAX),
    review_comment_message NVARCHAR(MAX),
    review_creation_date DATETIME2,
    review_answer_timestamp DATETIME2,

    CONSTRAINT FK_FactReviews_Orders
        FOREIGN KEY (order_id)
        REFERENCES dbo.DimOrders(order_id)
);
GO
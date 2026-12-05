USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Existing_Payment_Rows
FROM dbo.FactPayments;
USE olist_bi_project;
GO

SELECT
    COUNT(*) AS Total_Dates,
    COUNT(DISTINCT FullDate) AS Unique_Dates,
    MIN(FullDate) AS First_Date,
    MAX(FullDate) AS Last_Date
FROM dbo.DimDate;
USE olist_bi_project;
GO

DECLARE @StartDate DATE;
DECLARE @EndDate DATE;

SELECT @StartDate = MIN(CAST(order_purchase_timestamp AS DATE))
FROM dbo.olist_orders_dataset;

SELECT @EndDate = MAX(CAST(order_estimated_delivery_date AS DATE))
FROM dbo.olist_orders_dataset;

WITH Calendar AS (
    SELECT @StartDate AS CalendarDate

    UNION ALL

    SELECT DATEADD(DAY, 1, CalendarDate)
    FROM Calendar
    WHERE CalendarDate < @EndDate
)
INSERT INTO dbo.DimDate (
    DateKey,
    FullDate,
    CalendarYear,
    CalendarQuarter,
    MonthNumber,
    MonthName,
    DayNumber,
    DayName
)
SELECT
    CONVERT(INT, CONVERT(CHAR(8), CalendarDate, 112)),
    CalendarDate,
    YEAR(CalendarDate),
    DATEPART(QUARTER, CalendarDate),
    MONTH(CalendarDate),
    DATENAME(MONTH, CalendarDate),
    DAY(CalendarDate),
    DATENAME(WEEKDAY, CalendarDate)
FROM Calendar
OPTION (MAXRECURSION 0);
GO
-- Pivot query
SELECT *
FROM (
    SELECT CategoryName, UnitPrice
    FROM Products
) AS SourceTable
PIVOT (
    AVG(UnitPrice)
    FOR CategoryName IN ([Beverages], [Condiments], [Produce])
) AS PivotTable;

-- Group by query
SELECT CategoryName, AVG(UnitPrice) AS 'Avg Unit Price'
FROM Products
WHERE CategoryName IN ('Beverages', 'Condiments', 'Produce')
GROUP BY CategoryName;

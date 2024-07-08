-- Assume Categories is the table that contains CategoryID and CategoryName

-- Pivot query
SELECT *
FROM (
    SELECT Categories.CategoryName, Products.UnitPrice
    FROM Products
    INNER JOIN Categories ON Products.CategoryID = Categories.CategoryID
) AS SourceTable
PIVOT (
    AVG(UnitPrice)
    FOR CategoryName IN ([Beverages], [Condiments], [Produce])
) AS PivotTable;

-- Group by query
SELECT Categories.CategoryName, AVG(Products.UnitPrice) AS 'Avg Unit Price'
FROM Products
INNER JOIN Categories ON Products.CategoryID = Categories.CategoryID
WHERE Categories.CategoryName IN ('Beverages', 'Condiments', 'Produce')
GROUP BY Categories.CategoryName;

/*


Beverages Condiments Produce
37.9791	  23.0625	 32.37



    CategoryName     Avg Unit Price
1   Beverages	     37.9791
2   Condiments	     23.0625
3   Produce	         32.37


*/

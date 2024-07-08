DECLARE @ProductID int;
DECLARE discontinued_products CURSOR FOR
SELECT ProductID
FROM Products
WHERE Discontinued = 1;

OPEN discontinued_products;

FETCH NEXT FROM discontinued_products INTO @ProductID;

WHILE @@FETCH_STATUS = 0
BEGIN
    EXEC sp_remove_order_details_by_product_id @ProductID;
    FETCH NEXT FROM discontinued_products INTO @ProductID;
END;

CLOSE discontinued_products;
DEALLOCATE discontinued_products;

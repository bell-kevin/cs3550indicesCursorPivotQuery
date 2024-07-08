CREATE PROCEDURE sp_remove_order_details_by_product_id
    @ProductID int
AS
BEGIN
    DELETE FROM [Order Details]
    WHERE ProductID = @ProductID;
END;

CREATE PROCEDURE sp_remove_order_details_by_product_id
    @ProductID int
AS
BEGIN
    DELETE FROM [Order Details]
    WHERE ProductID = @ProductID;
END;
GO

-- Commands completed successfully.

-- Completion time: 2024-07-08T11:50:09.6051539-06:00

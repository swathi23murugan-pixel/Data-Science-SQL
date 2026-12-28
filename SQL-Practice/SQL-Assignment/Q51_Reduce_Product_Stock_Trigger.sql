USE RetailManagementDB;

DELIMITER //
CREATE TRIGGER ReduceStockAfterOrderItem
AFTER INSERT ON Order_Items
FOR EACH ROW
BEGIN
    UPDATE Products SET stock=stock-NEW.quantity WHERE product_id=NEW.product_id;
END //
DELIMITER ;

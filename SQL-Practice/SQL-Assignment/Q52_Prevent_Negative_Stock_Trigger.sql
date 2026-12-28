USE RetailManagementDB;

DELIMITER //
CREATE TRIGGER CheckProductStock
BEFORE INSERT ON Order_Items
FOR EACH ROW
BEGIN
    DECLARE available_stock INT;
    SELECT stock INTO available_stock FROM Products WHERE product_id=NEW.product_id;
    IF available_stock<NEW.quantity THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Insufficient product stock';
    END IF;
END //
DELIMITER ;

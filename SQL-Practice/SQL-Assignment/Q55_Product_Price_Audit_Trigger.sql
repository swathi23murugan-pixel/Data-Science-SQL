USE RetailManagementDB;

DELIMITER //
CREATE TRIGGER RecordProductPriceChange
AFTER UPDATE ON Products
FOR EACH ROW
BEGIN
    IF OLD.price<>NEW.price THEN
        INSERT INTO Product_Price_Audit(product_id,old_price,new_price) VALUES(OLD.product_id,OLD.price,NEW.price);
    END IF;
END //
DELIMITER ;
UPDATE Products SET price=price+10 WHERE product_id=1;
SELECT * FROM Product_Price_Audit;

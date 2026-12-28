USE RetailManagementDB;

DELIMITER //
CREATE PROCEDURE RegisterNewOrder(IN p_customer_id INT,IN p_product_id INT,IN p_quantity INT)
BEGIN
    DECLARE new_order_id INT;
    DECLARE current_price DECIMAL(10,2);
    DECLARE current_stock INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    START TRANSACTION;
    SELECT price,stock INTO current_price,current_stock FROM Products WHERE product_id=p_product_id FOR UPDATE;
    IF current_stock<p_quantity OR p_quantity<=0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid quantity or insufficient stock';
    END IF;
    SELECT COALESCE(MAX(order_id),100)+1 INTO new_order_id FROM Orders;
    INSERT INTO Orders VALUES(new_order_id,p_customer_id,CURDATE(),'Pending');
    INSERT INTO Order_Items VALUES((SELECT COALESCE(MAX(item_id),0)+1 FROM (SELECT item_id FROM Order_Items) x),new_order_id,p_product_id,p_quantity,current_price);
    COMMIT;
END //
DELIMITER ;
CALL RegisterNewOrder(1,2,1);

USE RetailManagementDB;

DELIMITER //
CREATE PROCEDURE UpdateProductPrice(IN p_product_id INT,IN p_percentage DECIMAL(5,2))
BEGIN
    UPDATE Products SET price=price+(price*p_percentage/100) WHERE product_id=p_product_id;
END //
DELIMITER ;
CALL UpdateProductPrice(2,10);

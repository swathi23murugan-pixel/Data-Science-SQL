USE RetailManagementDB;

DELIMITER //
CREATE PROCEDURE GetCustomerOrders(IN p_customer_id INT)
BEGIN
    SELECT * FROM Orders WHERE customer_id=p_customer_id;
END //
DELIMITER ;
CALL GetCustomerOrders(1);

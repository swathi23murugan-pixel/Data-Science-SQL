USE RetailManagementDB;

SELECT c.customer_id,c.name FROM Customers c WHERE NOT EXISTS(SELECT 1 FROM Orders o WHERE o.customer_id=c.customer_id AND o.order_date>=CURDATE()-INTERVAL 90 DAY);

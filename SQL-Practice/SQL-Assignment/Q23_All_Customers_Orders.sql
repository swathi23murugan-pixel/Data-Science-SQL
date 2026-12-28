USE RetailManagementDB;

SELECT c.name,o.order_id,o.order_date FROM Customers c LEFT JOIN Orders o ON c.customer_id=o.customer_id;

USE RetailManagementDB;

SELECT c.name,o.order_id,o.order_date,o.status FROM Customers c INNER JOIN Orders o ON c.customer_id=o.customer_id;

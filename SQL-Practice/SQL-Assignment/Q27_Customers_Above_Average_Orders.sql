USE RetailManagementDB;

SELECT c.customer_id,c.name,COUNT(o.order_id) AS order_count FROM Customers c JOIN Orders o ON c.customer_id=o.customer_id GROUP BY c.customer_id,c.name HAVING COUNT(o.order_id)>(SELECT AVG(order_count) FROM (SELECT COUNT(*) AS order_count FROM Orders GROUP BY customer_id) x);

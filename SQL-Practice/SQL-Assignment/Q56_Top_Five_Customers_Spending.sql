USE RetailManagementDB;

SELECT c.customer_id,c.name,SUM(oi.quantity*oi.unit_price) AS total_spending FROM Customers c JOIN Orders o ON c.customer_id=o.customer_id JOIN Order_Items oi ON o.order_id=oi.order_id GROUP BY c.customer_id,c.name ORDER BY total_spending DESC LIMIT 5;

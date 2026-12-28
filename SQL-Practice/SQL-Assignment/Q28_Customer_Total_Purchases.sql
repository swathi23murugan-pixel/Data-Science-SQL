USE RetailManagementDB;

SELECT c.name,COALESCE(SUM(oi.quantity*oi.unit_price),0) AS total_purchase FROM Customers c LEFT JOIN Orders o ON c.customer_id=o.customer_id LEFT JOIN Order_Items oi ON o.order_id=oi.order_id GROUP BY c.customer_id,c.name;

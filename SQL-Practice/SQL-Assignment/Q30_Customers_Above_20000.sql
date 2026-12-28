USE RetailManagementDB;

WITH CustomerSales AS (SELECT o.customer_id,SUM(oi.quantity*oi.unit_price) AS total_purchase FROM Orders o JOIN Order_Items oi ON o.order_id=oi.order_id GROUP BY o.customer_id) SELECT c.name,cs.total_purchase FROM CustomerSales cs JOIN Customers c ON c.customer_id=cs.customer_id WHERE cs.total_purchase>20000;

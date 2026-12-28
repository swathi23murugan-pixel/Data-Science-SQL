USE RetailManagementDB;

WITH CustomerReport AS (SELECT c.customer_id,c.name,COUNT(DISTINCT o.order_id) AS order_count,COALESCE(SUM(oi.quantity*oi.unit_price),0) AS total_purchase FROM Customers c LEFT JOIN Orders o ON c.customer_id=o.customer_id LEFT JOIN Order_Items oi ON o.order_id=oi.order_id GROUP BY c.customer_id,c.name), RankedReport AS (SELECT *,DENSE_RANK() OVER(ORDER BY total_purchase DESC) AS purchase_rank FROM CustomerReport) SELECT * FROM RankedReport ORDER BY purchase_rank;

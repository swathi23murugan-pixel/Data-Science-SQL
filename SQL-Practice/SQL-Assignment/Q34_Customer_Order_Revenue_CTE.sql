USE RetailManagementDB;

WITH OrderCount AS (SELECT customer_id,COUNT(*) AS total_orders FROM Orders GROUP BY customer_id), Revenue AS (SELECT o.customer_id,SUM(oi.quantity*oi.unit_price) AS total_revenue FROM Orders o JOIN Order_Items oi ON o.order_id=oi.order_id GROUP BY o.customer_id) SELECT c.name,COALESCE(oc.total_orders,0) AS total_orders,COALESCE(r.total_revenue,0) AS total_revenue FROM Customers c LEFT JOIN OrderCount oc ON c.customer_id=oc.customer_id LEFT JOIN Revenue r ON c.customer_id=r.customer_id;

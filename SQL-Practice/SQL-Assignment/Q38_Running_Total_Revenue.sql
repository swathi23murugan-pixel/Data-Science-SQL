USE RetailManagementDB;

SELECT order_id,order_date,SUM(order_total) OVER(ORDER BY order_date,order_id) AS running_revenue FROM (SELECT o.order_id,o.order_date,SUM(oi.quantity*oi.unit_price) AS order_total FROM Orders o JOIN Order_Items oi ON o.order_id=oi.order_id GROUP BY o.order_id,o.order_date) x;

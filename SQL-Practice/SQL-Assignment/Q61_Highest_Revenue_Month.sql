USE RetailManagementDB;

SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,SUM(oi.quantity*oi.unit_price) AS revenue FROM Orders o JOIN Order_Items oi ON o.order_id=oi.order_id GROUP BY sales_month ORDER BY revenue DESC LIMIT 1;

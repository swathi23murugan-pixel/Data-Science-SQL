USE RetailManagementDB;

WITH MonthlyRevenue AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,SUM(oi.quantity*oi.unit_price) AS revenue FROM Orders o JOIN Order_Items oi ON o.order_id=oi.order_id GROUP BY DATE_FORMAT(o.order_date,'%Y-%m')) SELECT sales_month,revenue,LAG(revenue) OVER(ORDER BY sales_month) AS previous_month_revenue FROM MonthlyRevenue;

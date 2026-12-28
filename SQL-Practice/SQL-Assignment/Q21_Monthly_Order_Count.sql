USE RetailManagementDB;

SELECT YEAR(order_date) AS order_year,MONTH(order_date) AS order_month,COUNT(*) AS total_orders FROM Orders GROUP BY YEAR(order_date),MONTH(order_date) ORDER BY order_year,order_month;

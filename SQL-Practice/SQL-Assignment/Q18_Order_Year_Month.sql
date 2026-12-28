USE RetailManagementDB;

SELECT order_id,YEAR(order_date) AS order_year,MONTH(order_date) AS order_month FROM Orders;

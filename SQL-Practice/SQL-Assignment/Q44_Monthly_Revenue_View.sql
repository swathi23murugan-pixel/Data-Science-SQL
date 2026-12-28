USE RetailManagementDB;

CREATE OR REPLACE VIEW Monthly_Revenue AS SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,SUM(oi.quantity*oi.unit_price) AS revenue FROM Orders o JOIN Order_Items oi ON o.order_id=oi.order_id GROUP BY DATE_FORMAT(o.order_date,'%Y-%m');
SELECT * FROM Monthly_Revenue;

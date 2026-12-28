USE RetailManagementDB;

WITH LatestOrders AS (SELECT customer_id,order_id,order_date,ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date DESC,order_id DESC) AS row_num FROM Orders) SELECT * FROM LatestOrders WHERE row_num=1;

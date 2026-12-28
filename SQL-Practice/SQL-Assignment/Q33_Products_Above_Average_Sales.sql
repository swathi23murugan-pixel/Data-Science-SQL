USE RetailManagementDB;

WITH ProductSales AS (SELECT p.product_id,p.product_name,COALESCE(SUM(oi.quantity),0) AS total_quantity FROM Products p LEFT JOIN Order_Items oi ON p.product_id=oi.product_id GROUP BY p.product_id,p.product_name) SELECT * FROM ProductSales WHERE total_quantity>(SELECT AVG(total_quantity) FROM ProductSales);

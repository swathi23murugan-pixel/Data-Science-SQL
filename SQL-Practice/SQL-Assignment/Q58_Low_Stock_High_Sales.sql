USE RetailManagementDB;

SELECT p.product_name,p.stock,SUM(oi.quantity) AS units_sold FROM Products p JOIN Order_Items oi ON p.product_id=oi.product_id GROUP BY p.product_id,p.product_name,p.stock HAVING p.stock<30 AND units_sold>=2;

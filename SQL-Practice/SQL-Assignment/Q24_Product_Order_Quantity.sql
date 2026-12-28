USE RetailManagementDB;

SELECT p.product_name,SUM(oi.quantity) AS total_quantity FROM Products p JOIN Order_Items oi ON p.product_id=oi.product_id GROUP BY p.product_id,p.product_name;

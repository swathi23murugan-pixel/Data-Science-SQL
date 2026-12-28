USE RetailManagementDB;

SELECT p.category,SUM(oi.quantity*oi.unit_price) AS revenue FROM Products p JOIN Order_Items oi ON p.product_id=oi.product_id GROUP BY p.category ORDER BY revenue DESC LIMIT 1;

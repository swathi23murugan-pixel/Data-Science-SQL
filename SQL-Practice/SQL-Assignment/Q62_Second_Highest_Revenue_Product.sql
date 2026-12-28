USE RetailManagementDB;

WITH ProductRevenue AS (SELECT p.product_id,p.product_name,SUM(oi.quantity*oi.unit_price) AS revenue FROM Products p JOIN Order_Items oi ON p.product_id=oi.product_id GROUP BY p.product_id,p.product_name), RankedProducts AS (SELECT *,DENSE_RANK() OVER(ORDER BY revenue DESC) AS sales_rank FROM ProductRevenue) SELECT * FROM RankedProducts WHERE sales_rank=2;

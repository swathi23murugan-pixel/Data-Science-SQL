USE RetailManagementDB;

WITH ProductTotals AS (SELECT p.product_id,p.product_name,p.category,COALESCE(SUM(oi.quantity),0) AS total_sold FROM Products p LEFT JOIN Order_Items oi ON p.product_id=oi.product_id GROUP BY p.product_id,p.product_name,p.category), RankedProducts AS (SELECT *,DENSE_RANK() OVER(PARTITION BY category ORDER BY total_sold DESC) AS sales_rank FROM ProductTotals) SELECT * FROM RankedProducts WHERE sales_rank=1;

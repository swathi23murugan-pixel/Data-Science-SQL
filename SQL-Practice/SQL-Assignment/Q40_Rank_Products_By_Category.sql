USE RetailManagementDB;

SELECT product_name,category,price,RANK() OVER(PARTITION BY category ORDER BY price DESC) AS category_rank FROM Products;

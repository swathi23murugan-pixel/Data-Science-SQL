USE RetailManagementDB;

CREATE OR REPLACE VIEW Product_Stock_Status AS SELECT product_id,product_name,stock FROM Products;
SELECT * FROM Product_Stock_Status;

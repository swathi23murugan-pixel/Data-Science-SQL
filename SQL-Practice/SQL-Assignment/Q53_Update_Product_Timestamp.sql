USE RetailManagementDB;

-- The updated_at column is created in 00_Database_Setup.sql with ON UPDATE CURRENT_TIMESTAMP.
UPDATE Products SET price=price+1 WHERE product_id=1;
SELECT product_id,updated_at FROM Products WHERE product_id=1;

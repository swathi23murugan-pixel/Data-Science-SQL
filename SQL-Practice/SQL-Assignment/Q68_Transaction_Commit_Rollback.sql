USE RetailManagementDB;

START TRANSACTION;
UPDATE Products SET stock=stock-1 WHERE product_id=2;
SELECT * FROM Products WHERE product_id=2;
COMMIT;
-- Use ROLLBACK instead of COMMIT to cancel the transaction.

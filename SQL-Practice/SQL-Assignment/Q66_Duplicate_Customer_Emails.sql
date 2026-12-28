USE RetailManagementDB;

SELECT email,COUNT(*) AS duplicate_count FROM Customers GROUP BY email HAVING COUNT(*)>1;

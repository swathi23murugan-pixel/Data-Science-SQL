USE RetailManagementDB;

SELECT city,COUNT(*) AS total_customers FROM Customers GROUP BY city;

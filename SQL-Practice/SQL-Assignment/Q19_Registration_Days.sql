USE RetailManagementDB;

SELECT name,DATEDIFF(CURDATE(),registration_date) AS days_since_registration FROM Customers;

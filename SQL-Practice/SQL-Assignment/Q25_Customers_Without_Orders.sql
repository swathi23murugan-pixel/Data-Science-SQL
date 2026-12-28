USE RetailManagementDB;

SELECT name FROM Customers WHERE customer_id NOT IN(SELECT customer_id FROM Orders);

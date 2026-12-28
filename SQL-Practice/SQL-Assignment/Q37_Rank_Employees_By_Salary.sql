USE RetailManagementDB;

SELECT name,salary,DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank FROM Employees;

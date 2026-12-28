USE RetailManagementDB;

SELECT name,department,salary,AVG(salary) OVER(PARTITION BY department) AS department_average FROM Employees;

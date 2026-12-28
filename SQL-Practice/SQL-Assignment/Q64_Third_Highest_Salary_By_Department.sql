USE RetailManagementDB;

WITH SalaryRanks AS (SELECT employee_id,name,department,salary,DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS salary_rank FROM Employees) SELECT * FROM SalaryRanks WHERE salary_rank=3;

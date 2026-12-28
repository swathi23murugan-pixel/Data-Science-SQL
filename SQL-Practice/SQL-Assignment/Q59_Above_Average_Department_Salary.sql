USE RetailManagementDB;

SELECT employee_id,name,department,salary FROM Employees WHERE department IN(SELECT department FROM Employees GROUP BY department HAVING AVG(salary)>(SELECT AVG(salary) FROM Employees));

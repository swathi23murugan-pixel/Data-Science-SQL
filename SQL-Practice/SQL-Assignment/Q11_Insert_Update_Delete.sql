USE RetailManagementDB;

INSERT INTO Employees VALUES(6,'Anu','Finance',32000);
UPDATE Employees SET salary=35000 WHERE employee_id=6;
DELETE FROM Employees WHERE employee_id=6;

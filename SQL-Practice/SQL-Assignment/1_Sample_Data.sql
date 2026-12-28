USE RetailManagementDB;

INSERT INTO Customers VALUES
(1,'Arun','arun@gmail.com','Chennai','2026-01-10'),
(2,'Bala','bala@gmail.com','Madurai','2026-02-15'),
(3,'Charu','charu@gmail.com','Chennai','2026-03-05'),
(4,'Divya','divya@gmail.com','Coimbatore','2026-04-12'),
(5,'Ezhil','ezhil@gmail.com','Trichy','2026-05-20'),
(6,'Farah','farah@gmail.com','Madurai','2026-06-18'),
(7,'Gokul','gokul@gmail.com','Chennai','2026-07-22'),
(8,'Hari','hari@gmail.com','Salem','2026-08-09'),
(9,'Isha','isha@gmail.com','Coimbatore','2026-09-14'),
(10,'Jaya','jaya@gmail.com','Trichy','2026-10-01');

INSERT INTO Products VALUES
(1,'Laptop','Electronics',55000,20,DEFAULT),
(2,'Mouse','Electronics',700,100,DEFAULT),
(3,'Keyboard','Electronics',1500,60,DEFAULT),
(4,'Chair','Furniture',4500,25,DEFAULT),
(5,'Table','Furniture',8000,15,DEFAULT),
(6,'Notebook','Stationery',100,200,DEFAULT),
(7,'Pen Set','Stationery',250,150,DEFAULT),
(8,'Headphones','Electronics',3000,40,DEFAULT);

INSERT INTO Employees VALUES
(1,'Kavin','Sales',30000),
(2,'Meena','HR',40000),
(3,'Ravi','IT',55000),
(4,'Nila','Sales',35000),
(5,'Surya','IT',60000);

INSERT INTO Orders VALUES
(101,1,'2026-10-02','Completed'),
(102,2,'2026-10-15','Completed'),
(103,1,'2026-11-03','Completed'),
(104,3,'2026-11-10','Completed'),
(105,4,'2026-11-20','Pending'),
(106,5,'2026-12-01','Completed'),
(107,6,'2026-12-05','Completed'),
(108,7,'2026-12-10','Cancelled'),
(109,8,'2026-12-15','Completed'),
(110,9,'2026-12-20','Completed');

INSERT INTO Order_Items VALUES
(1,101,1,1,55000),(2,101,2,2,700),
(3,102,4,1,4500),(4,102,6,5,100),
(5,103,3,2,1500),(6,103,8,1,3000),
(7,104,5,1,8000),(8,104,7,4,250),
(9,105,2,3,700),(10,106,1,1,55000),
(11,106,6,10,100),(12,107,8,2,3000),
(13,108,3,1,1500),(14,109,4,2,4500),
(15,110,7,5,250);

INSERT INTO Payments VALUES
(1,101,56400,'2026-10-02'),
(2,102,5000,'2026-10-15'),
(3,103,6000,'2026-11-03'),
(4,104,9000,'2026-11-10'),
(5,105,2100,'2026-11-20'),
(6,106,56000,'2026-12-01'),
(7,107,6000,'2026-12-05'),
(8,108,1500,'2026-12-10'),
(9,109,9000,'2026-12-15'),
(10,110,1250,'2026-12-20');

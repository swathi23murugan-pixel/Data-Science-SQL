USE RetailManagementDB;

DELETE FROM Order_Items WHERE order_id IN (SELECT order_id FROM Orders WHERE status='Cancelled');
DELETE FROM Payments WHERE order_id IN (SELECT order_id FROM Orders WHERE status='Cancelled');
DELETE FROM Orders WHERE status='Cancelled';

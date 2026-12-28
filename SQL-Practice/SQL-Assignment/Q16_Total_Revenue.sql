USE RetailManagementDB;

SELECT SUM(quantity*unit_price) AS total_revenue FROM Order_Items;

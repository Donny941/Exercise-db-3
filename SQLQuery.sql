select count(*) as TotalOrders
from Orders;


select count(*) as TotalCustomers
from Customers;

select count(*) as LondonCustomers
from Customers 
where City = 'London';

select AVG(Freight) as avgFreight
from Orders;

select AVG(Freight) as BOTTM 
from Orders 
where CustomerID = 'BOTTM';


SELECT CustomerID,
       SUM(Freight) AS Total
FROM Orders
GROUP BY CustomerID;

select City ,
       COUNT(*) as ClientCity
from Customers
group by City;

select OrderID,
		SUM(UnitPrice * Quantity) as TotalOrder
from [Order Details] as OrderDet
group by OrderID;

select OrderID = 1024,
		SUM(UnitPrice * Quantity) as TotalOrder
		from [Order Details] 
		where OrderID = 10248
		group by OrderID;


select c.CategoryName,
       COUNT(p.ProductID) as NumberOfProducts
from Categories   as c
left join Products as p on p.CategoryID = c.CategoryID
group by c.CategoryName;

select ShipCountry ,
	COUNT(*) as CountryOrder
	from Orders
	group by ShipCountry;


select ShipCountry,
		AVG(Freight) as CountFreight
		from  Orders 
		group by ShipCountry;
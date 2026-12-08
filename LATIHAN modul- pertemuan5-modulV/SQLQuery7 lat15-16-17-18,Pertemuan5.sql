SELECT YEAR(OrderDate), CustomerID, SUM(TotalDue)
FROM SalesOrder
WHERE YEAR(OrderDate) = 2023
GROUP BY GROUPING SETS ( (YEAR(OrderDate)), (CustomerID) );


SELECT SalesOrderID, OrderDate,
 ROW_NUMBER() OVER(ORDER BY OrderDate DESC) as Urutan
FROM SalesOrder;




SELECT SalesOrderID, OrderDate, TotalDue,
 SUM(TotalDue) OVER(ORDER BY OrderDate ROWS BETWEEN UNBOUNDED
PRECEDING AND CURRENT ROW) as RunningTotal
FROM SalesOrder;
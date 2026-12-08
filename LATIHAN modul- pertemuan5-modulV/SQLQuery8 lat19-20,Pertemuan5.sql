SELECT SalesOrderID, OrderDate, TotalDue,
 SUM(TotalDue) OVER(ORDER BY OrderDate ROWS BETWEEN UNBOUNDED
PRECEDING AND CURRENT ROW) as RunningTotal
FROM SalesOrder;

SELECT Name, ListPrice,
 NTILE(4) OVER(ORDER BY ListPrice) as PriceQuartile
FROM Product
WHERE ListPrice > 0;
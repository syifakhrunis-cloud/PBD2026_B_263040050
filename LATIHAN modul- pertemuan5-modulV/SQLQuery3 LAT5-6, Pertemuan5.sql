WITH SalesStats AS (
 SELECT SalesPersonID, SUM(TotalDue) as TotalSales
 FROM SalesOrder
 WHERE SalesPersonID IS NOT NULL
 GROUP BY SalesPersonID
)
SELECT * FROM SalesStats WHERE TotalSales > 1000000;



WITH RedProducts AS (
 SELECT ProductID, Name FROM Product WHERE Color = 'Red'
),
ExpensiveProducts AS (
 SELECT ProductID FROM Product WHERE ListPrice > 1000
)
SELECT r.Name
FROM RedProducts r
JOIN ExpensiveProducts e ON r.ProductID = e.ProductID;
Analisis:


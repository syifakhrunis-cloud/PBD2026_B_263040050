WITH Sales23 AS (
 SELECT SUM(TotalDue) as Total FROM SalesOrder WHERE
YEAR(OrderDate) = 2023
), Sales24 AS (
 SELECT SUM(TotalDue) as Total FROM SalesOrder WHERE
YEAR(OrderDate) = 2024
)
SELECT Sales23.Total as Sales2023, Sales24.Total as Sales2024
FROM Sales23, Sales24;




WITH CategoryTree AS (
 SELECT ID, ParentID, Name, 0 AS Level
 FROM Category WHERE ParentID IS NULL
 UNION ALL
 SELECT c.ID, c.ParentID, c.Name, ct.Level + 1
 FROM Category c
 JOIN CategoryTree ct ON c.ParentID = ct.ID
)
SELECT * FROM CategoryTree;

SELECT Name, ListPrice
FROM Product
WHERE ListPrice > (SELECT AVG(ListPrice) FROM Product);

SELECT CustomerID FROM Customer c
WHERE NOT EXISTS (
 SELECT 1 FROM SalesOrder s WHERE s.CustomerID = c.CustomerID);
SELECT Name, ListPrice, ProductCategoryID
FROM Product p1
WHERE ListPrice = (
 SELECT MAX(ListPrice)
 FROM Product p2
 WHERE p2.ProductCategoryID = p1.ProductCategoryID
);

SELECT AVG(OrderTotal)
FROM (
 SELECT SalesOrderID, SUM(LineTotal) as OrderTotal
 FROM SalesOrderDetail
 GROUP BY SalesOrderID
) AS SubTable;

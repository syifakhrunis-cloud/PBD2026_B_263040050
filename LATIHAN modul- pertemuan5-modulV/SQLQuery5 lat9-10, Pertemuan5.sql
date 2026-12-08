SELECT Name FROM Product WHERE Color = 'Blue'
UNION
SELECT Name FROM Product WHERE Color = 'Yellow';




SELECT CustomerID FROM SalesOrder WHERE YEAR(OrderDate) = 2022
INTERSECT
SELECT CustomerID FROM SalesOrder WHERE YEAR(OrderDate) = 2023;
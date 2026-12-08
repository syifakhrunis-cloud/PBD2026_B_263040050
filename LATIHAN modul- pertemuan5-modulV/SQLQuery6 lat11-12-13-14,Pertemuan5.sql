SELECT ProductID FROM Product
EXCEPT
SELECT ProductID FROM SalesOrderDetail;




SELECT YEAR(OrderDate) as Year, MONTH(OrderDate) as Month,
SUM(TotalDue) as Total
FROM SalesOrder
GROUP BY ROLLUP(YEAR(OrderDate), MONTH(OrderDate));



SELECT ProductID, LocationID, SUM(Quantity)
FROM ProductInventory
GROUP BY CUBE(ProductID, LocationID);



SELECT
 CASE WHEN GROUPING(YEAR(OrderDate)) = 1 THEN 'Grand Total' ELSE
CAST(YEAR(OrderDate) AS VARCHAR) END as Year,
 SUM(TotalDue)
FROM SalesOrder
GROUP BY ROLLUP(YEAR(OrderDate));
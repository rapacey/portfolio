-- Chapter 6: Set Operators
-- T-SQL Fundamentals 3rd Edition

/* Exercise 6-2

Write a query that generatees a virtual auxillary table of 10 numbers in the range 1-10
without using a looping construct. You do not need to guarantee any order of the rows. */

USE TSQLV4; 

SELECT 1 AS n
UNION ALL SELECT 2
UNION ALL SELECT 3
UNION ALL SELECT 4
UNION ALL SELECT 5
UNION ALL SELECT 6
UNION ALL SELECT 7
UNION ALL SELECT 8
UNION ALL SELECT 9
UNION ALL SELECT 10;

SELECT n
FROM (VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10))
     AS Nums(n);

/* Exercise 6-3

Write a query that returns customer and employee pairs that had order activity in 
January 2016 but not in February 2016 */

SELECT custid, empid
FROM Sales.Orders
WHERE orderdate >= '20160101' AND orderdate < '20160131'

EXCEPT

SELECT custid, empid
FROM Sales.Orders
WHERE orderdate >= '20160201' AND orderdate < '20160301';

/* Exercise 6-4

Write a query that returns customer and employee pairs that had order activity in 
January 2016 and February 2016 */

SELECT custid, empid
FROM Sales.Orders
WHERE orderdate >= '20160101' AND orderdate < '20160201'

INTERSECT

SELECT custid, empid
FROM Sales.Orders
WHERE orderdate >= '20160201' AND orderdate < '20160301';

/* Exercise 6-5

Write a query that returns customer and employee pairs that had order activity in 
both January 2016 and February 2016 but not in 2015 */

(SELECT custid, empid FROM Sales.Orders
WHERE orderdate >= '20160101' AND orderdate < '20160201'
INTERSECT
SELECT custid, empid FROM Sales.Orders
WHERE orderdate >= '20160201' AND orderdate < '20160301')
EXCEPT
SELECT custid, empid
FROM Sales.Orders
WHERE orderdate >= '20150101' AND orderdate < '20161231';

/* Exercise 6-6 */

SELECT country, region, city
FROM (SELECT 1 AS sortcolumn, country, region, city
     FROM HR.Employees
     UNION ALL
     SELECT 2, country, region, city
     FROM Production.Suppliers) AS D
ORDER BY sortcolumn, country, region, city;


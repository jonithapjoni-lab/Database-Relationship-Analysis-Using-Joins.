USE EcommerceDB;
SELECT C.CustomerID, C.Name, O.OrderID, O.OrderDate
FROM Customer C
INNER JOIN Orders O ON C.CustomerID = O.CustomerID;

SELECT O.OrderID, O.OrderDate, P.*
FROM Orders O
INNER JOIN Payment P ON O.OrderID = P.Order_ID;

SELECT C.Name, O.OrderID
FROM Customer C
LEFT JOIN Orders O ON C.CustomerID = O.CustomerID;

SELECT C.Name
FROM Customer C
LEFT JOIN Orders O ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;

SELECT P.ProductName
FROM Product P
LEFT JOIN Order_Details OD ON P.ProductID = OD.ProductID
WHERE OD.ProductID IS NULL;

SELECT O.OrderID, O.OrderDate, C.Name
FROM Customer C
RIGHT JOIN Orders O ON C.CustomerID = O.CustomerID;

SELECT P.*, O.OrderID, O.OrderDate
FROM Orders O
RIGHT JOIN Payment P ON O.OrderID = P.Order_ID;

SELECT C.Name,
       SUM(OD.Quantity * OD.UnitPrice) AS TotalSpent
FROM Customer C
JOIN Orders O ON C.CustomerID = O.CustomerID
JOIN Order_Details OD ON O.OrderID = OD.OrderID
GROUP BY C.CustomerID, C.Name
ORDER BY TotalSpent DESC;

SELECT C.Name, COUNT(O.OrderID) AS TotalOrders
FROM Customer C
LEFT JOIN Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.Name;
SELECT C.Name, O.OrderID, O.OrderDate
FROM Customer C
JOIN Orders O ON C.CustomerID = O.CustomerID;

SELECT COUNT(*) AS TotalTransactions
FROM Payment;

DESCRIBE Payment;

CREATE DATABASE datadrigger;
USE datadrigger;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(255)
);

INSERT INTO Customers (CustomerID, Name, Email, Address)
VALUES
(1, 'lalit', 'lalit@gmail.com', 'Ahmedabad'),
(2, 'mansi', 'mansi@gmail.com', 'viramgam'),
(3, 'kavy', 'kavy@gmail.com', 'bavla'),
(4, 'isha', 'isha@gmail.com', 'bhavnagar'),
(5, 'renish', 'renish@gmail.com', 'amreli');

SELECT * FROM Customers;

UPDATE Customers SET Address = 'Mumbai'
WHERE  CustomerID = 2;

SELECT * FROM Customers;

DELETE FROM Customers WHERE CustomerID = 5;

SELECT * FROM Customers;

SELECT * FROM customers WHERE Name = 'Alice';


CREATE TABLE orders(
  order_id int primary key,
  customer_id int,
  order_date date,
  totalamount decimal(10,2)
);

INSERT INTO orders (order_id,customer_id ,order_date,totalamount)
VALUES
(6, 1, '2026-11-25', 2500),
(7, 2, '2026-11-26', 1500),
(8, 3, '2026-11-27', 3000),
(9, 1, '2026-11-28', 4500),
(10, 4, '2026-11-29', 2000);

SELECT * FROM orders;

SELECT COUNT(*) AS Total_Orders
FROM orders;

DELETE FROM orders WHERE order_id BETWEEN 1 and 5;

SELECT * FROM orders;

select * from orders WHERE customer_id = 1;

UPDATE orders SET totalamount = 3500 WHERE  order_id = 1;

SELECT * FROM orders;

DELETE FROM orders WHERE order_id = 6;

SELECT * FROM orders;

SELECT *
FROM orders
WHERE order_date >= CURDATE() - INTERVAL 30 DAY;

SELECT
    MAX(TotalAmount) AS Highest_Amount,
    MIN(TotalAmount) AS Lowest_Amount,
    AVG(TotalAmount) AS Average_Amount
FROM orders;

#3 TABLE
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

DROP TABLE IF EXISTS Products;


CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

INSERT INTO Products (ProductID, ProductName, Price, Stock)
VALUES
(1, 'Laptop', 45000, 10),
(2, 'Mobile', 15000, 20),
(3, 'Keyboard', 800, 15),
(4, 'Mouse', 500, 25),
(5, 'Headphones', 2000, 12);

SELECT * FROM Products;

SELECT * FROM Products ORDER BY Price DESC;

UPDATE Products SET Price = 50000 WHERE ProductID = 1;

SELECT * FROM Products;

DELETE FROM Products WHERE Stock = 0;
SELECT * FROM Products;

SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000;

SELECT
    MAX(Price) AS Most_Expensive,
    MIN(Price) AS Cheapest
FROM Products;

#4 TABLE
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2)
);


DROP TABLE IF EXISTS OrderDetails;

INSERT INTO OrderDetails
(OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 1, 1, 1, 45000),
(2, 2, 2, 2, 30000),
(3, 3, 3, 3, 2400),
(4, 4, 4, 2, 1000),
(5, 5, 5, 1, 2000);

SELECT * FROM OrderDetails;

SELECT * FROM OrderDetails WHERE OrderID = 1;

SELECT SUM(SubTotal) AS Total_Revenue FROM OrderDetails;

SELECT ProductID,
SUM(Quantity) AS Total_Quantity
FROM OrderDetails
GROUP BY ProductID
ORDER BY Total_Quantity DESC
LIMIT 3;

select  COUNT(*) AS TimesSold from  OrderDetails  where ProductID = 2;


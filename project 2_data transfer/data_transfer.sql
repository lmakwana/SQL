CREATE DATABASE data_transfer;
USE data_transfer;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

INSERT INTO Customers VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

SELECT * FROM Customers;

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders VALUES
(101,1,'2023-07-01', 150.50),
(102,2,'2023-07-03', 200.75);

SELECT * FROM Orders;

CREATE TABLE Employees(
    Employees INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    salary DECIMAL(10,2)
);

INSERT INTO Employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);


SELECT * FROM Employees;

-- 1INNER JOIN: Retrieve all orders and customer details where orders exist.
SELECT 
o.OrderID,
o.OrderDate,
o.TotalAmount,
c.CustomerID,
c.FirstName,
c.LastName,
c.Email,
c.RegistrationDate 
FROM Orders o 
INNER JOIN Customers c 
ON o.CustomerID = c.CustomerID;

 -- 2. LEFT JOIN: Retrieve all customers and their corresponding orders
SELECT
c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID;
-- 3. RIGHT JOIN: Retrieve all orders and their corresponding customers (if any)
SELECT
    o.OrderID,
    o.OrderDate,
    o.TotalAmount,
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email
FROM Customers c
RIGHT JOIN Orders o
    ON c.CustomerID = o.CustomerID;
-- 4. FULL OUTER JOIN (MySQL mate LEFT JOIN + RIGHT JOIN UNION)
SELECT
c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
UNION
SELECT
c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID;

-- 5. Subquery: Customers who have placed orders worth more than the average amount
SELECT * FROM Customers WHERE CustomerID  in(select CustomerID from Orders where TotalAmount > (select avg(TotalAmount) FROM Orders));

-- 6. Subquery to find employees with salaries above the average salary
SELECT * FROM Employees WHERE Salary > (select AVG(salary) FROM Employees);

-- 7. Extract the year and month from the OrderDate
SELECT OrderID,OrderDate,year(OrderDate) AS Order_Year,month(OrderDate) as order_month from Orders;

-- 8. Calculate the difference in days between two dates (order date and current date)
SELECT OrderID,OrderDate,curdate() AS current_date_val,DATEDIFF(curdate(), OrderDate) AS days FROM Orders;

-- 9. Format the OrderDate to a more readable format (e.g., 'DD-MMM-YYYY') 
SELECT OrderID,date_format(OrderDate, '%d-%b-%Y') AS formatted_order_date FROM Orders;

-- 10. Concatenate FirstName and LastName to form a full name
SELECT CONCAT(FirstName, ' ',LastName) AS full_name FROM Customers;

-- 11. Replace part of a string (e.g., replace 'John' with 'Jonathan')
SELECT CustomerID, REPLACE(FirstName, 'John', 'Jonathan') AS updated_first_name FROM Customers;

-- 12. Convert FirstName to uppercase and LastName to lowercase
SELECT CustomerID,
           UPPER(FirstName) AS Upper_Firstname,
           LOWER(LastName) AS Lower_LastName
           FROM Customers;
 -- 13. Trim extra spaces from the Email field
 SELECT CustomerID, TRIM(Email) AS Trimed_email FROM Customers;

 -- 14. Calculate the running total of TotalAmount for each order
 SELECT OrderID,OrderDate,TotalAmount, SUM(TotalAmount) OVER(Order by OrderDate,OrderID)
AS RunnigTotal FROM Orders;

 -- 15. Rank orders based on TotalAmount using the RANK() function
 SELECT OrderID,TotalAmount, RANK() OVER (order by TotalAmount DESC) AS amount_rank FROM Orders;

 -- 16. Assign a discount based on TotalAmount in orders (> 1000: 10% off, > 500: 5% off)
 SELECT OrderID,TotalAmount, CASE WHEN TotalAmount > 1000 THEN '10% off'
 WHEN TotalAmount > 5000 THEN '5% off' ELSE 'No discount' END AS discount_eligible FROM Orders; 

 -- 17. Categorize employees' salaries as high, medium, or low
 SELECT Employees, FirstName, LastName, salary,
CASE
    WHEN salary >= 60000 THEN 'High'
    WHEN salary >= 52000 THEN 'Medium'
    ELSE 'Low'
END AS salary_category
FROM employees;


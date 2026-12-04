CREATE DATABASE Ecms;
USE ecms;

CREATE TABLE Products(
product_id INT PRIMARY KEY,
name VARCHAR(150),
category_id INT,
price DECIMAL(10,2),
stock_quantity INT,
added_date DATE,
FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

DROP TABLE  IF EXISTS Products;

CREATE TABLE Categories(
category_id INT PRIMARY KEY,
category_name VARCHAR(100)
);

CREATE TABLE Products(
product_id INT PRIMARY KEY,
name VARCHAR(150),
category_id INT,
price DECIMAL(10,2),
stock_quantity INT,
added_date DATE,
FOREIGN KEY (category_id) REFERENCES categories(category_id)
);


INSERT INTO Categories VALUES
(1,'cloth'),
(2,'fashion'),
(3,'electrics'),
(4,'cars'),
(5,'furniture'),
(6,'toys');

SELECT * FROM Categories;

insert into Products VALUES
(101,'t-shirt',1,500,3,'2023-07-01'),
(102,'american style',2,1000,4,'2024-08-02'),
(103,'mouse',3,300,5,'2025-03-04'),
(104,'honda',4,2000,6,'2022-04-05'),
(105,'sofa',5,6000,7,'2026-02-07'),
(106,'doll',6,700,8,'2021-02-08');

SELECT * FROM Products;

CREATE TABLE Customers(
    customer_id INT PRIMARY KEY,
    name VARCHAR(120),
    email VARCHAR(150),
    phone_number VARCHAR(150),
    address VARCHAR(255),
    registration_date DATE
);


INSERT into Customers VALUES
(1,'amit','amit@gmail.com',9876543210,'ahmedabad','2024-01-02'),
(2,'priya','priya@gmail.com',9826543210,'surat','2020-02-04'),
(3,'neha','neha@gmail.com',9476543210,'vadodra','2021-03-05'),
(4,'karan','karan@gmail.com',9676543210,'rajkot','2022-04-06'),
(5,'isha','isha@gmail.com',9776543210,'bhavnagar','2025-05-07'),
(6,'kavy','kavy@gmail.com',9976543210,'bavla','2023-06-08');


SELECT * FROM Customers;


CREATE TABLE Orders(
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);


INSERT INTO Orders VALUES
(101,1,'2024-02-03',400,'pending'),
(102,2,'2023-01-04',300,'shipped'),
(103,3,'2022-03-09',200,'delivered'),
(104,4,'2021-07-08',600,'cancelled'),
(105,5,'2020-05-06',700,'pending'),
(106,6,'2026-06-05',500,'shipped');

select * from Orders;

CREATE TABLE Order_Items(
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


INSERT INTO Order_Items VALUES
(1,101,101,2,799),
(2,102,102,9,897),
(3,103,103,8,991),
(4,104,104,3,392),
(5,105,105,5,293),
(6,106,106,7,500);

SELECT * FROM Order_Items;

CREATE TABLE Payments(
    payment_id INT,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(30),
    payment_status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Payments VALUES
(1,101,'2026-01-02','UPI','Paid'),
(2,102,'2025-02-03','Card','Failed'),
(3,103,'2024-03-04','Credit Card','Pending'),
(4,104,'2023-04-05','Paypal','Paid'),
(5,105,'2022-05-06','UPI','Failed'),
(6,106,'2022-06-07','PayPal','Paid');


SELECT * FROM Payments;

CREATE TABLE Shipping(
    shipping_id INT PRIMARY KEY,
    order_id INT,
    shipping_date DATE,
    delivery_date DATE,
    shipping_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);


INSERT INTO Shipping VALUES
(1,101,'2023-01-02','2023-03-03','In_Transit'),
(2,102,'2024-02-03','204-03-02','Delivered'),
(3,103,'2025-04-02','2025-04-05','Dispatched'),
(4,104,'2022-03-02','2022-03-04','In_Transit'),
(5,105,'2021-05-02','2021-05-03','Delivered'),
(6,106,'2026-07-04','2026-07-06','Dispatched');

SELECT * FROM Shipping;

-- tasks & functionalities
-- 1
INSERT INTO Products VALUES(107, 'charger', 3, 450, 10, '2026-11-01');
SELECT * FROM Products;

INSERT INTO Customers VALUES(7, 'dhruv', 'dhruv@gmail.com', '9556543210', 'anand', '2025-01-10');
SELECT * FROM Customers;

INSERT INTO Orders VALUES(107, 7, '2026-11-15', 450, 'pending');
SELECT * FROM Orders;

-- 1.2
UPDATE Products SET stock_quantity = stock_quantity - 1 WHERE product_id = 101;
SELECT * FROM Products;

-- 1.3
DELETE FROM Orders WHERE status = 'cancelled' AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY);


DELETE FROM Order_Items
WHERE order_id = 104;

DELETE FROM Orders
WHERE status = 'cancelled' AND order_date < '2026-11-04';

DELETE FROM Order_Items
WHERE order_id = 104;

DELETE FROM Payments
WHERE order_id = 104;

DELETE FROM Orders
WHERE status = 'cancelled' AND order_date < '2026-11-04';

-- 2
SELECT * FROM Orders WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- 2.2
SELECT * FROM Products ORDER BY price DESC LIMIT 5;

-- 2.3
SELECT customer_id, COUNT(order_id) AS total_orders 
FROM Orders 
GROUP BY customer_id HAVING COUNT(order_id) > 3;


-- 3
SELECT Orders. * FROM Orders JOIN Payments ON Orders.order_id = Payments.order_id 
WHERE Orders.status = 'pending' AND Payments.payment_status = 'Paid';

-- 3.2
SELECT * FROM Products WHERE NOT stock_quantity = 0;

-- 3.3

SELECT DISTINCT C.* FROM Customers c LEFT JOIN  Orders o on C.customer_id = o.customer_id 
WHERE YEAR(C.registration_date) > 2022 OR o.total_amount > 10000;

-- 4
SELECT * FROM Products ORDER BY price DESC;

-- 4.2
SELECT customer_id, COUNT(order_id) AS total_orders 
FROM Orders
GROUP BY customer_id;

-- 4.3
#show total revenue gene

-- 5
SELECT SUM(total_amount) AS  total_revenue FROM Orders;

-- 5.3
SELECT AVG(total_amount) AS avg_order FROM Orders;


-- 7 
-- 7.1
SELECT p.product_id, p.name AS product_name, c.category_name,p.price 
FROM Products p INNER JOIN Categories c ON p.category_id = c.category_id;

-- 8
SELECT * FROM Orders 
WHERE customer_id IN (
    SELECT customer_id FROM Customers
    GROUP BY customer_id
    ORDER BY SUM(total_amount) DESC LIMIT 1
);
-- 8.3

SELECT * FROM Products 
WHERE product_id NOT IN( 
    SELECT product_id FROM Order_Items
);

-- 9.2
SELECT shipping_id,order_id, DATEDIFF(delivery_date, shipping_date) AS days FROM shipping;

-- 9.3
SELECT order_id, DATE_FORMAT(order_date, '%d-%m-%Y') AS order_date FROM Orders;

-- 10
SELECT UPPER(name) AS customer_name FROM Products;

-- 10.2
SELECT TRIM(name) as customer_name FROM Customers;

-- 10.3
SELECT customer_id,name, IFNULL(email, 'not provid') AS email FROM Customers;
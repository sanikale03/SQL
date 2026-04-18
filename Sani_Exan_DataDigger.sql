------------------------------------------------ CustomersTable--------------------------------------------------------------------------
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(200)
);

INSERT INTO Customers (Name, Email, Address) VALUES
('Alice', 'alice@mail.com', 'Delhi'),
('Bob', 'bob@mail.com', 'Mumbai'),
('Charlie', 'charlie@mail.com', 'Bangalore'),
('David', 'david@mail.com', 'Hyderabad'),
('Eva', 'eva@mail.com', 'Chennai');
SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Pune'
WHERE Name = 'Bob';

DELETE FROM Customers
WHERE CustomerID = 3;

SELECT * FROM Customers
WHERE Name = 'Alice'; 

--------------------------------------------------------OrdersTable------------------------------------------------------------------------
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, CURDATE(), 55000),
(2, CURDATE() - INTERVAL 10 DAY, 15000),
(3, CURDATE() - INTERVAL 20 DAY, 14000),
(4, CURDATE() - INTERVAL 35 DAY, 2000),
(5, CURDATE(), 800);

SELECT * FROM Orders;

SELECT * FROM Orders
WHERE CustomerID = 1;

UPDATE Orders
SET TotalAmount = 18000
WHERE OrderID = 2;

DELETE FROM Orders
WHERE OrderID = 5;

SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

SELECT 
    MAX(TotalAmount) AS HighestOrder,
    MIN(TotalAmount) AS LowestOrder,
    AVG(TotalAmount) AS AverageOrder
FROM Orders;

-------------------------------------------------------- ProductsTable-------------------------------------------------------------------------------
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

INSERT INTO Products (ProductName, Price, Stock) VALUES
('Laptop', 55000, 10),
('Phone', 15000, 25),
('Tablet', 12000, 15),
('Headphones', 2000, 50),
('Charger', 800, 100);
SELECT * FROM Products;

SELECT * FROM Products
ORDER BY Price DESC;

UPDATE Products
SET Price = 16000
WHERE ProductName = 'Phone';

DELETE FROM Products
WHERE Stock = 0;

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

SELECT MAX(Price) AS MostExpensive, MIN(Price) AS Cheapest
FROM Products;


--------------------------------------------------------- OrderDetailsTable------------------------------------------------------------------------
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
s
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal) 
VALUES
(1, 1, 1, 55000),
(2, 2, 1, 15000),
(3, 3, 1, 12000),
(3, 4, 1, 2000),
(5, 5, 1, 800);

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

SELECT ProductID, SUM(Quantity) AS TotalOrdered
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalOrdered DESC
LIMIT 3;

SELECT ProductID, COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 2
GROUP BY ProductID;


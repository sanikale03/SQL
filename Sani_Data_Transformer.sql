CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100)
);

INSERT INTO Customers (FirstName, LastName, Email) VALUES
('John', 'Smith', '  john.smith@email.com '),
('Alice', 'Johnson', 'alice.j@email.com'),
('Robert', 'Brown', 'robert.b@email.com'),
('Maria', 'Garcia', 'maria.g@email.com'),
('David', 'Miller', 'david.m@email.com');

select * from Customers;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10,2)
);

INSERT INTO Employees (FirstName, LastName, Salary) VALUES
('Emma', 'Taylor', 90000),
('Liam', 'Wilson', 45000),
('Olivia', 'Moore', 30000),
('Noah', 'Anderson', 75000),
('Sophia', 'Thomas', 60000);

select * from Employees;

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2025-08-01', 1200),
(2, '2025-08-05', 800),
(3, '2025-08-10', 300),
(1, '2025-08-15', 600),
(4, '2025-09-01', 2000),
(5, '2025-09-10', 450);

select * from Orders;

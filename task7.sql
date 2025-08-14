show databases;
use task;
create database task;



-- Create Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    City VARCHAR(50),
    Email VARCHAR(100)
);

-- Create Products table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

-- Create Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Insert sample data
INSERT INTO Customers VALUES
(1, 'John Doe', 'Hyderabad', 'john@example.com'),
(2, 'Jane Smith', 'Bangalore', 'jane@example.com'),
(3, 'Amit Kumar', 'Mumbai', 'amit@example.com');

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Shoes', 'Fashion', 3000);

INSERT INTO Orders VALUES
(1001, 1, 101, 1, '2025-08-01'),
(1002, 2, 102, 2, '2025-08-02'),
(1003, 1, 103, 1, '2025-08-03');



-- View showing all customer orders
CREATE VIEW CustomerOrders AS
SELECT c.Name, c.City, p.ProductName, o.Quantity, o.OrderDate
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Products p ON o.ProductID = p.ProductID;

SELECT * FROM CustomerOrders;


-- Orders only from Hyderabad customers
CREATE VIEW HyderabadOrders AS
SELECT * FROM CustomerOrders
WHERE City = 'Hyderabad';

SELECT * FROM HyderabadOrders;


-- View with total price calculation
CREATE VIEW OrderWithTotal AS
SELECT o.OrderID, c.Name, p.ProductName, 
       o.Quantity, p.Price,
       (o.Quantity * p.Price) AS TotalAmount
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID;

SELECT * FROM OrderWithTotal;



-- View for Electronics category only
CREATE VIEW ElectronicsOrders AS
SELECT * FROM OrderWithTotal
WHERE ProductName IN ('Laptop', 'Mobile')
WITH CHECK OPTION;

select * from electronicsorders;


DROP VIEW IF EXISTS HyderabadOrders;
















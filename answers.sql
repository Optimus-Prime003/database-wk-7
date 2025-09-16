-- ALL CODES HAVE BEEN SUCCESFULLY EXECUTED ON MYSQL WORKBENCH

-- SOLUTION FOR QUESTION 1 (Achieving 1NF)
-- First tell the engine which Database to work with
USE salesdb;
-- Create a new table that is 1NF compliant from the given table ProductDetail:
CREATE TABLE ProductDetail (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100)
);

-- Insert transformed data into 1NF table
INSERT INTO ProductDetail (OrderID, CustomerName, Product)
VALUES
(101, "John Doe", "Laptop"),
(101, "John Doe", "Mouse"),
(102, "Jane Smith", "Tablet"),
(102, "Jane Smith", "Keyboard"),
(102, "Jane Smith", "Mouse"),
(103, "Emily Clark", "Phone");


-- SOLUTION FOR QUESTION 2 (Achieving 2NF)
-- Created Orderz table cause "Orders Table" already exist in SalesDB (OrderID → CustomerName)
CREATE TABLE Orderz (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Insert unique order records
INSERT INTO Orderz (OrderID, CustomerName)
VALUES
(101, "John Doe"),
(102, "Jane Smith"),
(103, "Emily Clark");

-- OrderItems table (OrderID + Product → Quantity)
CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orderz(OrderID)
);

-- Insert product details
INSERT INTO OrderItems (OrderID, Product, Quantity)
VALUES
(101, "Laptop", 2),
(101, "Mouse", 1),
(102, "Tablet", 3),
(102, "Keyboard", 1),
(102, "Mouse", 2),
(103, "Phone", 1);
DROP DATABASE IF EXISTS bankdb;

CREATE DATABASE bankdb;

USE bankdb;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Age INT,
    Balance DECIMAL(10,2),
    IsVIP BOOLEAN DEFAULT FALSE
);

CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    InterestRate DECIMAL(5,2),
    DueDate DATE,
    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);

INSERT INTO Customers VALUES
(1, 'Ravi', 65, 15000, FALSE),
(2, 'Priya', 45, 9000, FALSE),
(3, 'Arun', 70, 25000, FALSE),
(4, 'Meena', 30, 5000, FALSE);

INSERT INTO Loans VALUES
(101, 1, 8.5, '2026-07-10'),
(102, 2, 9.0, '2026-08-15'),
(103, 3, 7.5, '2026-07-20'),
(104, 4, 8.0, '2026-09-01');

SELECT * FROM Customers;
SELECT * FROM Loans;

UPDATE Loans l
JOIN Customers c
ON l.CustomerID = c.CustomerID
SET l.InterestRate = l.InterestRate - 1
WHERE c.Age > 60;

SELECT * FROM Loans;

UPDATE Customers
SET IsVIP = TRUE
WHERE Balance > 10000;

SELECT * FROM Customers;

SELECT
    c.CustomerName,
    l.LoanID,
    l.DueDate
FROM Customers c
JOIN Loans l
ON c.CustomerID = l.CustomerID
WHERE l.DueDate BETWEEN CURDATE()
AND DATE_ADD(CURDATE(), INTERVAL 30 DAY);
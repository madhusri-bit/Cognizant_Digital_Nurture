USE bankdb;

CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    Balance DECIMAL(10,2),
    AccountType VARCHAR(20)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

INSERT INTO Accounts VALUES
(101,1,50000,'Savings'),
(102,2,30000,'Savings'),
(103,3,20000,'Current'),
(104,4,40000,'Savings');

INSERT INTO Employees VALUES
(1,'Arun','IT',50000),
(2,'Priya','HR',45000),
(3,'Ravi','IT',60000),
(4,'Meena','Finance',55000);

DELIMITER //

CREATE PROCEDURE ProcessMonthlyInterest()
BEGIN
    UPDATE Accounts
    SET Balance = Balance + (Balance * 0.01)
    WHERE AccountType = 'Savings';
END //

DELIMITER ;

CALL ProcessMonthlyInterest();

SELECT * FROM Accounts;

DELIMITER //

CREATE PROCEDURE UpdateEmployeeBonus(
    IN dept VARCHAR(50),
    IN bonusPercent DECIMAL(5,2)
)
BEGIN
    UPDATE Employees
    SET Salary = Salary + (Salary * bonusPercent / 100)
    WHERE Department = dept;
END //

DELIMITER ;

CALL UpdateEmployeeBonus('IT',10);

SELECT * FROM Employees;

DELIMITER //

CREATE PROCEDURE TransferFunds(
    IN fromAcc INT,
    IN toAcc INT,
    IN amount DECIMAL(10,2)
)
BEGIN
    DECLARE sourceBalance DECIMAL(10,2);

    SELECT Balance
    INTO sourceBalance
    FROM Accounts
    WHERE AccountID = fromAcc;

    IF sourceBalance >= amount THEN
        UPDATE Accounts
        SET Balance = Balance - amount
        WHERE AccountID = fromAcc;

        UPDATE Accounts
        SET Balance = Balance + amount
        WHERE AccountID = toAcc;

        SELECT 'Transfer Successful' AS Message;
    ELSE
        SELECT 'Insufficient Balance' AS Message;
    END IF;
END //

DELIMITER ;

CALL TransferFunds(101,102,5000);

SELECT * FROM Accounts;
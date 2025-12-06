-- 1. Create the Database
CREATE DATABASE BankAnalyticsDB;
GO

USE BankAnalyticsDB;
GO

-- 2. Create a Table for Transactions
CREATE TABLE DailyTransactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountNo VARCHAR(20),
    TransactionDate DATETIME DEFAULT GETDATE(),
    Amount DECIMAL(18, 2),
    TransactionType VARCHAR(50),
    Status VARCHAR(20)
);
GO
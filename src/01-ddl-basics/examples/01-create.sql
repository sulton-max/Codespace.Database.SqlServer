-- Create a new database
CREATE DATABASE SalesDB;
GO

-- Create a new schema inside the database
USE SalesDB;
GO

CREATE SCHEMA Sales AUTHORIZATION dbo;
GO

-- Create a table within the schema
CREATE TABLE Sales.Customers
(
  CustomerID INT IDENTITY(1,1) PRIMARY KEY,
  FirstName NVARCHAR(50) NOT NULL,
  LastName NVARCHAR(50) NOT NULL,
  Email NVARCHAR(100) UNIQUE,
  CreatedAt DATETIME DEFAULT GETDATE()
);

-- Create an index
CREATE INDEX IX_Customers_Email ON Sales.Customers (Email);
GO

-- Create a view
CREATE VIEW Sales.vw_ActiveCustomers
AS
  SELECT CustomerID, FirstName, LastName, Email
  FROM Sales.Customers
  WHERE Email IS NOT NULL
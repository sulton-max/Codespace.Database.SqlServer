-- Create Foreign Key Constraint
CREATE TABLE Sales.Orders(
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    Price INT NOT NULL,
    CustomerID INT NOT NULL,
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID)
        REFERENCES Sales.Clients (CustomerID)
        ON DELETE CASCADE
);
-- Add a column to a table
ALTER TABLE Sales.Customers
ADD PhoneNumber NVARCHAR(20);

-- Alter column type
ALTER TABLE Sales.Customers
ALTER COLUMN PhoneNumber NVARCHAR(30);

-- Add a constraint
ALTER TABLE Sales.Customers
ADD CONSTRAINT CK_Customer_Email CHECK (Email like '%@%');

-- Drop a column
ALTER TABLE Sales.Customers
DROP COLUMN PhoneNumber;

GO;

-- Alter a view definition
ALTER VIEW Sales.vw_ActiveCustomers
AS
  SELECT CustomerID, FirstName, LastName
  FROM Sales.Customers
  WHERE Email IS NOT NULL
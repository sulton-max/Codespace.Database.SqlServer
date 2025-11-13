-- Rename a table
EXEC sp_rename '[Sales].[Customers]', 'Sales.Clients'

-- Rename a column
EXEC sp_rename '[Sales].[Customers].[Email]', 'EmailAddress', 'COLUMN'

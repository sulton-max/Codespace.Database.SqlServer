



## Slot 1 -T-SQL Fundamentals

### Database Basics

Column creation syntax

```sql
ColumnName DataType [NULL | NOT NULL]
    [IDENTITY(seed, increment)]
    [PRIMARY KEY | UNIQUE | CHECK (condition) | DEFAULT (expression)
     | FOREIGN KEY REFERENCES other_table(column)]
```

#### Using a batch in query

We need to start batch before these commands with `GO` command :

- USE <db>
- CREATE/ALTER DATABASE
- CREATE SCHEMA
- CREATE/ALTER VIEW
- CREATE/ALTER FUNCTION (scalar or table-valued)
- CREATE/ALTER PROCEDURE
- CREATE/ALTER TRIGGER (DML/DDL)

### DDL Basics

DDL - Data Definition Language Commands. DDL commands are SQL statements used to define, modify or remove database structures.

#### [CREATE command](./materials/01-tsql-fundamentals/examples/01-create.sql)

- to create database, schema, table, index, view

#### [ALTER command](./materials/01-tsql-fundamentals/examples/01-alter.sql)

- to update table to add, drop, rename or update type of a column
- to update selected columns in a view

#### [DROP command](./materials/01-tsql-fundamentals/examples/03-drop.sql)

- to drop view, index, table, schema, database

#### [TRUNCATE command](./materials/01-tsql-fundamentals/examples/04-truncate.sql)

- to remove all rows from a table without changing it's structure
- faster than `DELETE` since doesn't log each row deletion, but cannot be used if table is referenced by a FK

#### [RENAME Stored Procedure](./materials/01-tsql-fundamentals/examples/05-rename.sql)

- to rename a table, column

#### [Extended Property Stored Procedure](./materials/01-tsql-fundamentals/examples/06-extended.sql)

- to add, view and remove an extended property

#### [Constraints](./materials/01-tsql-fundamentals/examples/07-constraints.sql)

- to enforce data integrity at schema level
- to create checks, FK relations

### Data Types

#### [Constraints](./materials/01-tsql-fundamentals/examples/07-constraints.sql)

- to enforce data integrity at schema level
- to create checks, FK relations

# Deprecated Types

> **Note:** These types exist for backward compatibility only. Do not use in new development.

## Type Reference

| Deprecated Type | Replacement      | Storage    | Why Deprecated                                   |
|-----------------|------------------|------------|--------------------------------------------------|
| `TEXT`          | `VARCHAR(MAX)`   | Up to 2 GB | No string functions, can't use in variables      |
| `NTEXT`         | `NVARCHAR(MAX)`  | Up to 2 GB | Same limitations as TEXT                         |
| `IMAGE`         | `VARBINARY(MAX)` | Up to 2 GB | No binary functions support                      |
| `TIMESTAMP`     | `ROWVERSION`     | 8 bytes    | Name implies date/time but stores binary version |

## Migration Examples

```sql
-- Old (deprecated)
CREATE TABLE dbo.LegacyTable
(
    Description  TEXT,
    Notes        NTEXT,
    FileData     IMAGE,
    Version      TIMESTAMP
);

-- New (correct)
CREATE TABLE dbo.ModernTable
(
    Description  VARCHAR(MAX),
    Notes        NVARCHAR(MAX),
    FileData     VARBINARY(MAX),
    Version      ROWVERSION
);
```

## Key Differences

| Feature                           | TEXT/NTEXT/IMAGE | VARCHAR(MAX)/VARBINARY(MAX) |
|-----------------------------------|------------------|-----------------------------|
| String functions (LEN, SUBSTRING) | &#10007; Limited | &#10003; Full support       |
| Use in variables                  | &#10007; No      | &#10003; Yes                |
| Use in table expressions          | &#10007; No      | &#10003; Yes                |
| Comparison operators              | &#10007; No      | &#10003; Yes                |
| UNION/INTERSECT/EXCEPT            | &#10007; No      | &#10003; Yes                |

## TIMESTAMP vs ROWVERSION

```sql
-- TIMESTAMP is just an alias for ROWVERSION
-- Both create the same 8-byte binary column
CREATE TABLE dbo.Example
(
    RowVer1  TIMESTAMP,   -- works but misleading name
    RowVer2  ROWVERSION   -- preferred, clearer intent
);

-- Neither stores date/time data!
-- Use DATETIME2 for actual timestamps
```
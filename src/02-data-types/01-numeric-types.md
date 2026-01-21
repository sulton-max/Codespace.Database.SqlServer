# Numeric Types

## Type Reference

| Data Type      | Description               | Storage         | Range / Max            | Notes                                      |
|----------------|---------------------------|-----------------|------------------------|--------------------------------------------|
| `BIT`          | Boolean-like (0, 1, NULL) | 1 byte / 8 cols | 0 or 1                 | Multiple BIT columns share bytes           |
| `TINYINT`      | Unsigned integer          | 1 byte          | 0 &#8594; 255          | No negatives                               |
| `SMALLINT`     | Signed integer            | 2 bytes         | -32,768 &#8594; 32,767 | &#8212;                                    |
| `INT`          | Signed integer            | 4 bytes         | -2.1B &#8594; 2.1B     | Most common for IDs                        |
| `BIGINT`       | Signed integer            | 8 bytes         | ±9.2 quintillion       | Unix timestamps (ms)                       |
| `DECIMAL(p,s)` | Exact numeric             | 5-17 bytes      | Up to 38 digits        | p=precision, s=scale                       |
| `NUMERIC(p,s)` | Exact numeric             | 5-17 bytes      | Up to 38 digits        | Synonym for DECIMAL                        |
| `MONEY`        | Currency (4 decimals)     | 8 bytes         | ±922 trillion          | Legacy; prefer DECIMAL                     |
| `SMALLMONEY`   | Currency (4 decimals)     | 4 bytes         | ±214,748               | Legacy; prefer DECIMAL                     |
| `REAL`         | Floating point            | 4 bytes         | ~7 digits precision    | Alias for FLOAT(24)                        |
| `FLOAT(n)`     | Floating point            | 4-8 bytes       | ~7-15 digits precision | n≤24 &#8594; 4 bytes; n>24 &#8594; 8 bytes |

## Decision Matrix

| Scenario                             | Choose                             | Why                                         |
|--------------------------------------|------------------------------------|---------------------------------------------|
| Age, small counts                    | `TINYINT`                          | Range 0-255 sufficient, saves space         |
| Standard IDs, counters               | `INT`                              | Best balance of range and performance       |
| Unix timestamps (ms), very large IDs | `BIGINT`                           | Needs 64-bit range                          |
| Money, prices, taxes                 | `DECIMAL(19,4)` or `DECIMAL(10,2)` | Exact precision; avoid MONEY (legacy)       |
| Scientific calculations              | `FLOAT`                            | Approximation acceptable, wide range needed |
| Percentages, rates                   | `DECIMAL(5,2)`                     | Exact precision for 0.00 to 999.99          |

## Examples

```sql
CREATE TABLE dbo.NumericExamples
(
    -- Boolean-like
    IsActive           BIT,

    -- Integer types (exact)
    Age                TINYINT,
    YearSmall          SMALLINT,
    CustomerID         INT IDENTITY(1,1),
    UnixTimestampMs    BIGINT,

    -- Decimal types (exact)
    Price              DECIMAL(10, 2),
    TaxRate            NUMERIC(5, 2),
    BigWholeNumber     DECIMAL(38, 0),

    -- Currency types (legacy)
    AmountMoney        MONEY,
    SmallAmountMoney   SMALLMONEY,

    -- Floating point (approximate)
    MeasurementReal    REAL,
    MeasurementFloat   FLOAT(53)
);
GO
```

## Practice

### Create a table with the following columns

- `IsEnabled` – boolean-like flag (0/1)
- `AgeValue` – small positive whole number
- `TemperatureReading` – decimal value with exact precision
- `AccountBalance` – monetary value with fractional cents
- `LargeCounter` – very large integer exceeding 32-bit range
- `ExperimentValue` – approximate scientific value
- `DailyVisitors` – standard integer count
- `HighPrecisionId` – extremely large integer (up to 38 digits)
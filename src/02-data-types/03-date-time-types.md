# Date / Time Types

## Type Reference

| Data Type           | Description               | Storage    | Range / Max                       | Notes                                     |
|---------------------|---------------------------|------------|-----------------------------------|-------------------------------------------|
| `DATE`              | Date only (no time)       | 3 bytes    | 0001-01-01 &#8594; 9999-12-31     | &#8212;                                   |
| `TIME(n)`           | Time only (no date)       | 3-5 bytes  | 00:00:00 &#8594; 23:59:59.9999999 | n = fractional seconds (0-7)              |
| `DATETIME`          | Legacy date+time          | 8 bytes    | 1753-01-01 &#8594; 9999-12-31     | ~3.33 ms precision; legacy                |
| `DATETIME2(n)`      | Modern date+time          | 6-8 bytes  | 0001-01-01 &#8594; 9999-12-31     | n = fractional seconds (0-7); recommended |
| `DATETIMEOFFSET(n)` | Date+time with UTC offset | 8-10 bytes | 0001-01-01 &#8594; 9999-12-31     | Stores timezone offset (±14:00)           |
| `SMALLDATETIME`     | Old limited date+time     | 4 bytes    | 1900-01-01 &#8594; 2079-06-06     | 1-minute precision; deprecated            |

## Decision Matrix

| Scenario                                 | Choose              | Why                                              |
|------------------------------------------|---------------------|--------------------------------------------------|
| Birth dates, due dates (no time needed)  | `DATE`              | Smaller storage (3 bytes), clearer intent        |
| Timestamps for auditing, logging         | `DATETIME2(3)`      | 1ms precision, efficient, modern standard        |
| High-precision timestamps (IoT, trading) | `DATETIME2(7)`      | 100ns precision when sub-millisecond needed      |
| Multi-timezone applications, APIs        | `DATETIMEOFFSET(3)` | Preserves timezone context                       |
| Business hours, schedules (time only)    | `TIME(0)`           | No date component, 1-second precision            |
| Legacy system compatibility              | `DATETIME`          | Only for existing systems; use DATETIME2 for new |

## Examples

```sql
CREATE TABLE dbo.DateTimeExamples
(
    -- Date only
    BirthDate        DATE,

    -- Time only
    StartTime        TIME(0),
    PreciseTime      TIME(7),

    -- Legacy datetime
    LegacyCreatedAt  DATETIME,

    -- Modern datetime (recommended)
    CreatedAt        DATETIME2(3),
    HighPrecision    DATETIME2(7),

    -- With timezone offset
    EventTimeUTC     DATETIMEOFFSET(3)
);
GO
```

## Practice

### Create a table with the following columns

- `BirthDate` – date of birth (date only)
- `WorkShiftStart` – start time of a shift (time only)
- `LegacyCreatedAt` – creation timestamp from an old legacy system
- `CreatedAtPrecise` – standard audit timestamp with millisecond-level precision
- `HighPrecisionEvent` – timestamp for high-frequency events (sub-millisecond)
- `EventWithOffset` – timestamp that must store timezone information
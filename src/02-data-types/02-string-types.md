# String Types

## Type Reference

| Data Type       | Description                  | Storage          | Range / Max     | Notes                        |
|-----------------|------------------------------|------------------|-----------------|------------------------------|
| `CHAR(n)`       | Fixed-length, non-Unicode    | 1 byte/char      | 1 &#8594; 8,000 | Pads with spaces             |
| `VARCHAR(n)`    | Variable-length, non-Unicode | 1 byte/char + 2  | 1 &#8594; 8,000 | &#8212;                      |
| `VARCHAR(MAX)`  | Variable-length, non-Unicode | 1 byte/char + 2  | Up to 2 GB      | Out-of-row if > 8 KB         |
| `NCHAR(n)`      | Fixed-length, Unicode        | 2 bytes/char     | 1 &#8594; 4,000 | Pads with spaces             |
| `NVARCHAR(n)`   | Variable-length, Unicode     | 2 bytes/char + 2 | 1 &#8594; 4,000 | Supports all languages/emoji |
| `NVARCHAR(MAX)` | Variable-length, Unicode     | 2 bytes/char + 2 | Up to 2 GB      | JSON, international text     |

## Decision Matrix

| Scenario                                  | Choose                         | Why                                       |
|-------------------------------------------|--------------------------------|-------------------------------------------|
| User names, comments, international text  | `NVARCHAR(n)`                  | Supports Unicode (emoji, Chinese, Arabic) |
| Email addresses, URLs (ASCII-only)        | `VARCHAR(255)`                 | Half the storage of NVARCHAR              |
| Fixed codes (country='US', state='CA')    | `CHAR(2)`                      | Always same length, no waste              |
| JSON data                                 | `NVARCHAR(MAX)`                | JSON requires Unicode support             |
| Log messages, descriptions (English-only) | `VARCHAR(n)` or `VARCHAR(MAX)` | Saves 50% storage vs NVARCHAR             |
| Product codes (fixed like 'PROD000123')   | `CHAR(10)`                     | Fixed format, no padding waste            |

## Comparisons

### CHAR/NCHAR vs VARCHAR/NVARCHAR

**Choose CHAR/NCHAR when:**
- 100% of values are exactly the same length
- Length is small (< 50 characters)
- Examples: country codes, state codes, fixed SKUs

**Choose VARCHAR/NVARCHAR when:**
- Any length variance exists
- User input or external data
- Examples: names, emails, descriptions

| Aspect                                  | CHAR/NCHAR          | VARCHAR/NVARCHAR       |
|-----------------------------------------|---------------------|------------------------|
| Storage (2-char value in size-10 field) | 10 bytes (wastes 8) | 4 bytes (2 + overhead) |
| Index size                              | Full declared width | Actual data length     |
| Performance                             | < 1% difference     | < 1% difference        |

**Storage at scale (1M rows, CHAR(50) vs VARCHAR(50)):**

| Avg Length | CHAR(50) | VARCHAR(50) | Waste            |
|------------|----------|-------------|------------------|
| 8 chars    | 50 MB    | 10 MB       | 40 MB            |
| 45 chars   | 50 MB    | 47 MB       | 3 MB             |
| 50 chars   | 50 MB    | 52 MB       | VARCHAR overhead |

**Bottom line:** Default to VARCHAR/NVARCHAR. Use CHAR only for truly fixed-length system codes.

## Examples

```sql
CREATE TABLE dbo.StringExamples
(
    -- Fixed-length (pads with spaces)
    CountryCode      CHAR(2),
    StateCode        NCHAR(2),

    -- Variable-length, non-Unicode
    EmailAddress     VARCHAR(255),
    LogMessage       VARCHAR(MAX),

    -- Variable-length, Unicode
    UserName         NVARCHAR(100),
    Description      NVARCHAR(500),
    JsonData         NVARCHAR(MAX)
);
GO
```

## Practice

### Create a table with the following columns

- `CountryCode` – 2 characters, fixed length
- `StateCode` – 2 characters with Unicode support, fixed length
- `FirstName` – up to 50 characters, ASCII only
- `LastName` – up to 50 characters, ASCII only
- `AboutMe` – up to 512 characters with Unicode support
- `Biography` – long text, ASCII only
- `UserObject` – JSON data
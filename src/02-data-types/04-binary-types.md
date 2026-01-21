# Binary Types

## Type Reference

| Data Type          | Description               | Storage     | Range / Max     | Notes                       |
|--------------------|---------------------------|-------------|-----------------|-----------------------------|
| `BINARY(n)`        | Fixed-length binary       | n bytes     | 1 &#8594; 8,000 | Pads with zeros             |
| `VARBINARY(n)`     | Variable-length binary    | n bytes + 2 | 1 &#8594; 8,000 | &#8212;                     |
| `VARBINARY(MAX)`   | Large binary data         | varies      | Up to 2 GB      | Out-of-row if > 8 KB        |
| `UNIQUEIDENTIFIER` | GUID (globally unique ID) | 16 bytes    | &#8212;         | NEWID() / NEWSEQUENTIALID() |
| `ROWVERSION`       | Auto-incrementing binary  | 8 bytes     | &#8212;         | Changes on every UPDATE     |

## Decision Matrix

| Scenario                                     | Choose                          | Why                               |
|----------------------------------------------|---------------------------------|-----------------------------------|
| Encryption keys (fixed size)                 | `BINARY(16)` or `BINARY(32)`    | Fixed AES-128/256 key size        |
| File uploads (PDFs, images)                  | `VARBINARY(MAX)`                | Supports files up to 2 GB         |
| Password hashes                              | `BINARY(32)` or `VARBINARY(64)` | Fixed hash size (SHA-256, bcrypt) |
| Primary keys in distributed systems          | `UNIQUEIDENTIFIER`              | Globally unique, merge-friendly   |
| Optimistic concurrency control               | `ROWVERSION`                    | Automatic change detection        |
| Small binary data (tokens, encrypted values) | `VARBINARY(256)`                | Sized appropriately, efficient    |

## Examples

```sql
CREATE TABLE dbo.BinaryExamples
(
    -- Fixed-length binary (pads with zeros)
    EncryptionKey    BINARY(16),
    PasswordHash     BINARY(32),

    -- Variable-length binary
    EncryptedToken   VARBINARY(256),
    FileContent      VARBINARY(MAX),

    -- GUID (globally unique identifier)
    RecordID         UNIQUEIDENTIFIER DEFAULT NEWID(),
    SequentialID     UNIQUEIDENTIFIER DEFAULT NEWSEQUENTIALID(),

    -- Auto-incrementing version
    RowVersion       ROWVERSION
);
GO
```

## Practice

### Create a table with the following columns

- `EncryptedToken` – short encrypted binary value
- `ProfileImage` – variable-size image or file upload
- `DocumentData` – very large binary payload (PDF, contracts, media)
- `SystemGuid` – globally unique identifier for distributed systems
- `VersionMarker` – auto-updating value for optimistic concurrency
# Special Types

## Type Reference

| Data Type     | Description                    | Storage           | Range / Max | Notes                                      |
|---------------|--------------------------------|-------------------|-------------|--------------------------------------------|
| `XML`         | Stores XML documents           | Up to 2 GB        | &#8212;     | XQuery support; optional schema validation |
| `GEOMETRY`    | Flat-earth spatial (Cartesian) | varies            | &#8212;     | For CAD, floor plans                       |
| `GEOGRAPHY`   | Round-earth spatial (lat/long) | varies            | &#8212;     | GPS, accurate Earth distances              |
| `SQL_VARIANT` | Stores multiple data types     | Up to 8,016 bytes | &#8212;     | Use sparingly; prefer typed columns        |
| `HIERARCHYID` | Represents hierarchical trees  | 1-892 bytes       | &#8212;     | Org charts, categories, file trees         |
| `TABLE`       | Table-valued parameter (TVP)   | in-memory         | &#8212;     | For passing rowsets to stored procs        |

## Decision Matrix

| Scenario                              | Choose        | Why                                         |
|---------------------------------------|---------------|---------------------------------------------|
| Configuration data with structure     | `XML`         | Schema validation, XQuery support           |
| Mapping, GIS applications (lat/long)  | `GEOGRAPHY`   | Earth-aware distance calculations           |
| CAD, floor plans (flat coordinates)   | `GEOMETRY`    | Cartesian plane, no Earth curvature         |
| Dynamic property bags                 | `SQL_VARIANT` | Avoid if possible; use separate columns     |
| Organizational charts, file trees     | `HIERARCHYID` | Built-in tree operations, efficient queries |
| Passing multiple rows to stored procs | `TABLE` (TVP) | Type-safe, better than temp tables          |

## Examples

```sql
CREATE TABLE dbo.SpecialExamples
(
    -- XML storage
    ConfigXML         XML,

    -- Spatial data
    FloorPlan         GEOMETRY,
    DeliveryLocation  GEOGRAPHY,

    -- Dynamic type (use sparingly)
    PropertyValue     SQL_VARIANT,

    -- Hierarchical data
    OrgPath           HIERARCHYID,
    OrgLevel          AS OrgPath.GetLevel()
);
GO

-- Table-valued parameter (TVP)
CREATE TYPE dbo.OrderItemType AS TABLE
(
    ProductID   INT,
    Quantity    INT,
    UnitPrice   DECIMAL(10, 2)
);
GO
```

## Practice

### Create a table with the following columns

- `InvoiceXML` – structured invoice data
- `DeliveryLocation` – GPS coordinates for delivery address
- `WarehouseMap` – 2D floor plan coordinates
- `DynamicAttribute` – stores different data types (avoid in real scenarios)
- `CategoryPath` – hierarchical product category structure
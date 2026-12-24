# Set 1 – Retail Inventory Management

## Files
- [`schema.sql`](./schema.sql) – Creates `retail_inventory` with 5 InnoDB tables and constraints.
- [`seed_data.sql`](./seed_data.sql) – Inserts at least 10 rows per table (12 products, 12 inventory rows).
- [`reports.sql`](./reports.sql) – Runs UPDATE/DELETE before-and-after checks, 4 failing inserts, and system DB inspection.

## 1. Anomalies in the Original Spreadsheet
Original sheet columns: `SKU, product_name, category, supplier_name, supplier_phone, warehouse, quantity, reorder_level`

| Anomaly Type | Problem in Single Spreadsheet |
|---|---|
| **Insert Anomaly** | Cannot add a new supplier, category, or warehouse until at least one product SKU is stocked. |
| **Update Anomaly** | Changing a supplier phone number requires updating every product row from that supplier; missing one row creates conflicting numbers. |
| **Delete Anomaly** | Deleting the last discontinued SKU stocked from a supplier or warehouse wipes out that supplier's phone number or warehouse info. |

## 2. Normalisation to 3NF
- **1NF:** Ensure every column holds a single atomic value and each row is uniquely identified by `(sku, warehouse_id)`.
- **2NF:** Remove partial dependencies: `product_name`, `category`, `supplier`, and `reorder_level` depend only on `sku`, so move stock `quantity` into `inventory`.
- **3NF:** Remove transitive dependencies: `category_name` depends on `category_id`, `supplier_phone` depends on `supplier_name`/`supplier_id`, and `city` depends on `warehouse_id`. Separate tables: `categories`, `suppliers`, `warehouses`, `products`, `inventory`.

## 3. ER Diagram

```mermaid
erDiagram
    CATEGORIES ||--o{ PRODUCTS : classifies
    SUPPLIERS ||--o{ PRODUCTS : supplies
    PRODUCTS ||--o{ INVENTORY : stocked_in
    WAREHOUSES ||--o{ INVENTORY : stores

    CATEGORIES {
        int category_id PK
        varchar category_name UK
    }
    SUPPLIERS {
        int supplier_id PK
        varchar supplier_name UK
        varchar supplier_phone UK
    }
    WAREHOUSES {
        int warehouse_id PK
        varchar warehouse_name UK
        varchar city
    }
    PRODUCTS {
        varchar sku PK
        varchar product_name
        int category_id FK
        int supplier_id FK
        int reorder_level
        varchar is_discontinued
    }
    INVENTORY {
        int inventory_id PK
        varchar sku FK
        int warehouse_id FK
        int quantity
    }
```

## 4. Failing-Insert Evidence (Verified in MySQL)

| Test Case | Constraint Tested | Exact MySQL Error |
|---|---|---|
| Duplicate `sku = 'SKU-001'` | Primary Key | `ERROR 1062 (23000): Duplicate entry 'SKU-001' for key 'products.PRIMARY'` |
| Missing parent `category_id = 999` | Foreign Key | `ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails (fk_products_category)` |
| Negative `quantity = -5` | CHECK (`quantity >= 0`) | `ERROR 3819 (HY000): Check constraint 'chk_quantity_non_neg' is violated.` |
| `product_name = NULL` | NOT NULL | `ERROR 1048 (23000): Column 'product_name' cannot be null` |

## 5. System Databases Exploration

| System Database | Tables Observed | Purpose |
|---|---:|---|
| `information_schema` | 79 | Read-only metadata views describing databases, tables, columns, engines, and row estimates. |
| `mysql` | 38 | User accounts, privileges, roles, and server system settings. |
| `performance_schema` | 111 | Live server execution metrics, waits, memory, and query diagnostics. |
| `sys` | 101 | Human-friendly views built on top of `performance_schema` and `information_schema`. |

After running `ANALYZE TABLE`, `information_schema.TABLES` reports all 5 tables of `retail_inventory` using the `InnoDB` engine with `10` rows each (after deleting the 2 discontinued SKUs).

```text
this readme documents the retail inventory normalization, anomalies, and er diagram.
it records all four verified mysql failing insert errors from reports.sql.
it also summarizes the four mysql system databases and innodb table metadata.
```

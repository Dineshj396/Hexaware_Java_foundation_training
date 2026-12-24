# Set 2 – Bank Branch Accounts

## Files
- [`schema.sql`](./schema.sql) – Creates `bank_accounts` with 5 InnoDB tables, `AUTO_INCREMENT`, `UNIQUE`, and `CHECK` rules.
- [`seed_data.sql`](./seed_data.sql) – Inserts sample branches, managers, customers, accounts, and joint account links.
- [`reports.sql`](./reports.sql) – Tests `DELETE`/`TRUNCATE`/`DROP`, runs CRUD and filter queries, and runs `ALTER TABLE` / `RENAME TABLE`.

## 1. Normalisation to 3NF / BCNF and Keys
Original sheet columns: `customer, address, account_number, account_type, branch, relationship_manager, balance`

- **1NF:** Store one atomic value per cell; support multiple holders per account with a junction table (`account_holders`).
- **2NF:** Move `customer_name`, `address`, and `phone` into `customers`, and account attributes into `accounts`.
- **3NF / BCNF:** Move branch details into `branches` and relationship manager details into `relationship_managers` so every non-key determinant is a candidate key.

| Table | Primary Key | Candidate Keys | Composite Key |
|---|---|---|---|
| `branches` | `branch_id` | `branch_id`, `branch_name` | — |
| `relationship_managers` | `rm_id` | `rm_id`, `rm_email` | — |
| `customers` | `customer_id` | `customer_id`, `phone` | — |
| `accounts` | `account_id` | `account_id`, `account_number` | — |
| `account_holders` | `(account_id, customer_id)` | `(account_id, customer_id)` | `(account_id, customer_id)` |

## 2. ER Diagram

```mermaid
erDiagram
    BRANCHES ||--o{ RELATIONSHIP_MANAGERS : employs
    BRANCHES ||--o{ ACCOUNTS : hosts
    RELATIONSHIP_MANAGERS ||--o{ ACCOUNTS : manages
    ACCOUNTS ||--o{ ACCOUNT_HOLDERS : has
    CUSTOMERS ||--o{ ACCOUNT_HOLDERS : owns

    BRANCHES {
        int branch_id PK
        varchar branch_name UK
        varchar city
    }
    RELATIONSHIP_MANAGERS {
        int rm_id PK
        varchar rm_name
        varchar rm_email UK
        int branch_id FK
    }
    CUSTOMERS {
        int customer_id PK
        varchar customer_name
        varchar address
        varchar phone UK
    }
    ACCOUNTS {
        int account_id PK
        varchar account_number UK
        varchar account_type
        int branch_id FK
        int rm_id FK
        decimal balance
        date opened_date
    }
    ACCOUNT_HOLDERS {
        int account_id PK, FK
        int customer_id PK, FK
        varchar holder_role
    }
```

## 3. Data Type Justification

| Column | Chosen Type | Reason |
|---|---|---|
| `balance` | `DECIMAL(15,2)` | Stores exact base-10 currency values up to 9.9 trillion with 2 paise/cent decimals and avoids binary rounding errors from `FLOAT`/`DOUBLE`. |
| `account_id`, `customer_id`, `branch_id`, `rm_id` | `INT AUTO_INCREMENT` | Compact integer surrogate keys that index quickly and generate unique IDs automatically. |
| `account_number` | `VARCHAR(20) UNIQUE` | Preserves alphanumeric prefixes (`ACC1001`) and leading zeros without arithmetic overflow. |
| `account_type` | `VARCHAR(20)` + `CHECK` | Restricts allowed values cleanly to `SAVINGS`, `CURRENT`, `SALARY`, and `FD`. |
| `opened_date` | `DATE` | Supports exact calendar comparisons such as `BETWEEN` for quarterly reporting. |

## 4. `DELETE` vs `TRUNCATE` vs `DROP` (Verified on `tx_test`)

| Command | SQL Type | Rollback in Transaction? | Effect on `AUTO_INCREMENT` | Structure Kept? |
|---|---|---|---|---|
| `DELETE FROM tx_test` | DML | Yes (3 rows restored on `ROLLBACK`) | Keeps counter (next insert got `id = 4`) | Yes |
| `TRUNCATE TABLE tx_test` | DDL | No (implicit commit) | Resets counter (next insert got `id = 1`) | Yes |
| `DROP TABLE tx_test` | DDL | No (implicit commit) | Table and counter removed completely | No |

## 5. `ALTER TABLE` & `RENAME TABLE` Effects
1. `ALTER TABLE customers ADD COLUMN kyc_status VARCHAR(20) NOT NULL DEFAULT 'PENDING';` – Adds `kyc_status` to `customers` and fills existing rows with `'PENDING'`.
2. `RENAME TABLE relationship_managers TO branch_managers;` – Renames the table in place and MySQL automatically updates the foreign key on `accounts` to reference `branch_managers`.
3. `ALTER TABLE accounts DROP CHECK chk_balance_non_neg;` – Removes the non-negative balance check constraint while keeping the column and data intact (confirmed via `SHOW CREATE TABLE accounts`).

```text
this readme documents bank accounts normalization, candidate and composite keys, and the er diagram.
it explains why decimal is used for money and compares delete, truncate, and drop results.
it also lists the exact effects of adding kyc_status, renaming a table, and dropping a check rule.
```

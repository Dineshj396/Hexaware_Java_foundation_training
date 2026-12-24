# Set 3 – Hospital Patient Records

## Files
- [`schema.sql`](./schema.sql) – Creates `hospital_records` with `department`, `doctor`, `patient`, `visit`, and `billing`.
- [`seed_data.sql`](./seed_data.sql) – Inserts sample hospital rows with default status `'OPEN'`.
- [`reports.sql`](./reports.sql) – Runs CRUD operations, monthly patient and department-doctor queries, and demo DB rename/drop/recreate steps.

## 1. Normalisation to 3NF (Decomposition Steps)
Original sheet columns: `patient, address, doctor, department, visit_date, diagnosis, prescription, bill_amount`

1. **Extract `department`:** Separate `department_id`, `department_name`, and `floor_no` so department details are not repeated for every doctor or visit.
2. **Extract `doctor`:** Store `doctor_id`, `doctor_name`, `specialization`, and `department_id` FK. Removes transitive dependency `doctor -> department`.
3. **Extract `patient`:** Store `patient_id`, `patient_name`, `address`, and `phone` so updating an address happens in one row only.
4. **Create `visit`:** Store each appointment (`visit_id`, `patient_id`, `doctor_id`, `visit_date`, `diagnosis`, `prescription`, `status` defaulting to `'OPEN'`).
5. **Extract `billing`:** Store payment details (`bill_id`, `visit_id`, `bill_amount`, `bill_status` defaulting to `'OPEN'`) separately from clinical notes with `bill_amount >= 0.00`.

## 2. ER Diagram

```mermaid
erDiagram
    DEPARTMENT ||--o{ DOCTOR : has
    PATIENT ||--o{ VISIT : attends
    DOCTOR ||--o{ VISIT : conducts
    VISIT ||--|| BILLING : generates

    DEPARTMENT {
        int department_id PK
        varchar department_name UK
        int floor_no
    }
    DOCTOR {
        int doctor_id PK
        varchar doctor_name
        varchar specialization
        int department_id FK
    }
    PATIENT {
        int patient_id PK
        varchar patient_name
        varchar address
        varchar phone UK
    }
    VISIT {
        int visit_id PK
        int patient_id FK
        int doctor_id FK
        date visit_date
        varchar diagnosis
        varchar prescription
        varchar status
    }
    BILLING {
        int bill_id PK
        int visit_id PK, UK, FK
        decimal bill_amount
        varchar bill_status
    }
```

## 3. Database & Table Lifecycle Steps (File Effects)

| Step | SQL Command | What Happens to Files on Disk (InnoDB) |
|---|---|---|
| Create DB | `CREATE DATABASE hospital_demo;` | MySQL creates a new subfolder `datadir/hospital_demo/` for that schema. |
| Create Table | `CREATE TABLE temp_notes (...);` | InnoDB creates `temp_notes.ibd` inside `datadir/hospital_demo/` and records metadata in the data dictionary. |
| Rename Table | `RENAME TABLE temp_notes TO visit_notes;` | The tablespace file is renamed to `visit_notes.ibd` with all rows preserved (`Follow up after 7 days`). |
| Drop DB | `DROP DATABASE hospital_demo;` | MySQL deletes `visit_notes.ibd`, removes the `hospital_demo/` directory, and deletes metadata entries permanently. |
| Recreate DB | `CREATE DATABASE hospital_demo;` | Creates a fresh empty `hospital_demo/` folder; `SHOW TABLES` returns empty because old data is gone. |

## 4. SQL vs NoSQL Comparison (Hospital Patient Records)

| Aspect | SQL (MySQL 8.4 LTS) | NoSQL (e.g., MongoDB) |
|---|---|---|
| **Structure** | Fixed normalized tables (`patient`, `doctor`, `department`, `visit`, `billing`) linked by foreign keys. | Flexible JSON-like documents where visits, prescriptions, and bills can be embedded together. |
| **Consistency** | Strong ACID consistency with transactions, foreign keys, `CHECK`, and `DEFAULT` rules enforced by the engine. | Often eventual consistency by default; multi-document transactions exist but carry extra overhead. |
| **Scalability** | Typically scales vertically (bigger server); horizontal sharding is more complex across joins. | Designed to scale horizontally across clusters by sharding collections by `patient_id` or region. |
| **Typical Use** | Billing, structured patient master data, audits, and multi-table reports requiring strict accuracy. | Unstructured clinical notes, lab sensor streams, imaging metadata, and rapidly changing medical forms. |

```text
this readme documents the five 3nf hospital tables, decomposition steps, and er diagram.
it explains what happens to innodb files during create, rename, drop, and recreate steps.
it also provides a concise sql vs nosql comparison table for hospital patient records.
```

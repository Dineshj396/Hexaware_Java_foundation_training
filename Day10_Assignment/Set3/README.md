# Set 3 – Hospital Bed Capacity Control

## Files
- [`setup.sql`](./setup.sql) – Creates `hospital_capacity` (`wards`, `admissions`, `admission_audit`).
- [`triggers.sql`](./triggers.sql) – Creates `trg_before_admission_insert` plus `AFTER INSERT`/`UPDATE`/`DELETE` triggers on `admissions`.
- [`test_evidence.sql`](./test_evidence.sql) – Tests single `INSERT`/`UPDATE`/`DELETE` lifecycle and a multi-row `INSERT` exceeding ICU capacity.

## 1. Multi-Row `INSERT` Behaviour on InnoDB
- `ICU` starts with `capacity = 2` and `occupied_beds = 1` (only **1 bed free**).
- The multi-row statement tries to admit both `Sneha Iyer` and `Kabir Joshi` into `ICU`.
  1. Row 1 (`Sneha Iyer`) passes `BEFORE INSERT`, inserts, and `AFTER INSERT` increments `occupied_beds` to `2`.
  2. Row 2 (`Kabir Joshi`) fires `BEFORE INSERT`, sees `2 >= 2`, and raises `ERROR 1644 (45000): Ward is at full bed capacity`.
  3. On InnoDB, the error aborts and **rolls back the entire multi-row `INSERT` statement** atomically — neither patient is admitted, `occupied_beds` stays `1`, and `total_audit_rows` stays `3`.

## 2. When `CHECK` or a Stored Procedure Is Better Than a Trigger

| Alternative | When It Is Better Than a Trigger | Example in This Scenario |
|---|---|---|
| `CHECK` constraint | Simple single-row rule referencing only columns of that same row (no cross-table lookups). | `CHECK (occupied_beds <= capacity)` directly on `wards` guarantees bed count never exceeds capacity. |
| Stored procedure | Explicit multi-step workflow that callers should see, control, and return structured `OUT` status/IDs from. | `sp_admit_patient` locking the ward row, checking capacity, inserting the admission, and logging the audit explicitly. |

## 3. Testing the Trigger from Java Using JDBC
```java
String sql = "INSERT INTO admissions (ward_id, patient_name, admit_date, status) VALUES (?, ?, ?, ?)";
try (PreparedStatement ps = conn.prepareStatement(sql)) {
    ps.setInt(1, 1);
    ps.setString(2, "Extra Patient");
    ps.setString(3, "2026-12-31");
    ps.setString(4, "ADMITTED");
    ps.executeUpdate();
} catch (SQLException e) {
    System.out.println(e.getSQLState() + " " + e.getErrorCode() + ": " + e.getMessage());
}
```
When the ward is full, JDBC catches `SQLException` with `SQLState = "45000"`, `ErrorCode = 1644`, and `Message = "Ward is at full bed capacity"`. The test then asserts that `occupied_beds` and `COUNT(*)` from `admissions` and `admission_audit` did not change.

```text
this readme explains how innodb rolls back both rows when a multi row insert exceeds icu capacity.
it compares triggers with check constraints and stored procedures for enforcing bed capacity rules.
it also shows how a java jdbc test catches sqlstate 45000 and verifies no partial row was saved.
```

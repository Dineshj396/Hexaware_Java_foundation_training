# Set 2 – Insurance Premium Processing

## Files
- [`setup.sql`](./setup.sql) – Creates `insurance_renewal` (`customers`, `policies`, `renewal_audit`).
- [`views.sql`](./views.sql) – Creates `vw_policy_due` showing policies due in 30 days while hiding `pan_number` and `bank_account`.
- [`procedures.sql`](./procedures.sql) – Defines `fn_premium_with_no_claim_discount` and `sp_renew_policy` (validation, NCD, audit, exit handler).
- [`cursor.sql`](./cursor.sql) – Cursor procedure `sp_lapse_policies_cursor` with `INOUT` running counter vs set-based rewrite.

## 1. Cursor vs Set-Based Comparison Note

| Aspect | Cursor (`sp_lapse_policies_cursor`) | Set-Based (`INSERT ... SELECT` + `UPDATE`) |
|---|---|---|
| Rows processed | Marks `POL-103` and `POL-104` `LAPSED` and logs 2 audit rows. | Marks `POL-103` and `POL-104` `LAPSED` and logs 2 audit rows. |
| Running count | Uses `INOUT p_processed_count INT` (`@cnt` returns `2`). | Uses `ROW_COUNT()` after the statement or separate `COUNT(*)`. |
| Best fit | When each row needs custom procedural logic or external side effects. | Bulk status updates and batch audit logging at scale. |
| Simplicity & speed | More verbose and slower row-by-row execution. | Shorter SQL and faster bulk execution inside InnoDB. |

## 2. Verified Renewal & Validation Output
- `vw_policy_due` lists `POL-101` (`2027-01-10`) and `POL-102` (`2027-01-20`) without exposing `pan_number` or `bank_account`.
- `CALL sp_renew_policy(1)` applies the 10% no-claim discount (`20000.00` → `18000.00`), extends `due_date` to `2028-01-10`, sets `premium_paid = 'YES'`, and writes an audit row.
- `CALL sp_renew_policy(2)` fails because `pending_claim = 1`:
  `ERROR 1644 (45000) at line 75: Cannot renew policy with a pending claim`

```text
this readme compares the lapsed policy cursor procedure with its set based rewrite in set 2.
it notes how the inout parameter passes the running count of two processed policies back to callers.
it also confirms the ten percent no claim discount renewal and the pending claim error 1644.
```

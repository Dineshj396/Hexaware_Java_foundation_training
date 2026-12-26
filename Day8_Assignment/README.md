# Day 8 – CTEs, Window Functions and Transactions (MySQL 8.4 LTS)

Complete transaction scripts, CTE and window-function reports, verified MySQL outputs, and real two-session concurrency notes for all 3 assignment sets.

## Folder Structure

| Folder | Business Scenario | Files |
|---|---|---|
| [`Set1/`](./Set1) | Bank Funds Transfer | [`setup.sql`](./Set1/setup.sql), [`transfer.sql`](./Set1/transfer.sql), [`statement_cte.sql`](./Set1/statement_cte.sql), [`README.md`](./Set1/README.md) |
| [`Set2/`](./Set2) | Airline Seat Booking | [`setup.sql`](./Set2/setup.sql), [`booking_transaction.sql`](./Set2/booking_transaction.sql), [`ranking_report.sql`](./Set2/ranking_report.sql), [`README.md`](./Set2/README.md) |
| [`Set3/`](./Set3) | Retail Inventory Reservation | [`setup.sql`](./Set3/setup.sql), [`reservation.sql`](./Set3/reservation.sql), [`rank_report.sql`](./Set3/rank_report.sql), [`README.md`](./Set3/README.md) |

```text
this readme links all three day 8 mysql assignment sets covering ctes, window functions, and transactions.
set 1 covers bank transfers, set 2 covers airline seat locking, and set 3 covers stock reservation.
every script and two session experiment was verified live against mysql 8.0.40 innodb.
```

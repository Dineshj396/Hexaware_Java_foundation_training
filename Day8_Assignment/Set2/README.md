# Set 2 – Airline Seat Booking

## Files
- [`setup.sql`](./setup.sql) – Creates `airline_booking` (`flights`, `seats`, `bookings`) with unique constraints preventing double booking.
- [`booking_transaction.sql`](./booking_transaction.sql) – Atomically locks seat `12A` using `SELECT ... FOR UPDATE`, inserts the booking, and marks it `BOOKED`.
- [`ranking_report.sql`](./ranking_report.sql) – Compares `RANK()` vs `DENSE_RANK()`, computes running revenue via CTE + `SUM() OVER`, and lists above-average fares.

## 1. Two-Session Row Locking Observation (`SELECT ... FOR UPDATE`)
Simultaneous booking test on `seats` where `seat_id = 5` (`12A` on `AI-101`):
1. **Session A** runs `START TRANSACTION; SELECT seat_id, seat_status FROM seats WHERE seat_id = 5 FOR UPDATE;` and holds the exclusive row lock for 3 seconds.
2. **Session B** (started 0.5 s later with `innodb_lock_wait_timeout = 1`) executes the same `SELECT ... FOR UPDATE` on `seat_id = 5`.
3. **Observed Result in Session B:**
   ```text
   ERROR 1205 (HY000) at line 1: Lock wait timeout exceeded; try restarting transaction
   ```
4. **Why This Matters:** Without `FOR UPDATE`, both sessions could read `AVAILABLE` and try to book the same seat. With InnoDB row locking + `UNIQUE(seat_id)` on `bookings`, only one passenger wins seat `12A`; the second session waits safely and retries/sees `BOOKED` after Session A commits.

## 2. `RANK()` vs `DENSE_RANK()` Difference (Flight `AI-101`)

| Passenger | Fare | `RANK()` | `DENSE_RANK()` |
|---|---:|---:|---:|
| Aarav Patel | `7500.00` | `1` | `1` |
| Meera Nair | `6000.00` | `2` | `2` |
| Diya Menon | `5500.00` | `3` | `3` |
| Rohan Verma | `5500.00` | `3` | `3` |
| Sneha Iyer | `4200.00` | **`5`** | **`4`** |

`Diya Menon` and `Rohan Verma` tie at `5500.00` (both rank `3`). `RANK()` leaves a gap and gives `Sneha Iyer` rank `5`, while `DENSE_RANK()` gives consecutive rank `4` with no gap.

```text
this readme records the real two session select for update lock timeout error on seat 12a.
it explains how row locking and the unique seat constraint prevent double booking in innodb.
it also shows how rank leaves a gap after tied fares while dense_rank stays consecutive.
```

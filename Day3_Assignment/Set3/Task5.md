# Set 3 – Task 5: Business Value vs Effort, Planning Poker & Story Point vs Hour

**Scenario:** Hospital Appointment Booking Application (`HOSP`) · Full backlog: [`backlog.md`](./backlog.md)

## Prioritisation Table (Business Value vs Effort)

| Rank | Key | Story Title | Value (1–10) | Effort (SP) | V/E Ratio | Quadrant | Poker Votes |
|:---:|---|---|:---:|:---:|:---:|---|---|
| 1 | HOSP-1 | Search Doctors by Specialty & Location *(Ref)* | 9 | **2** | 4.50 | **Quick Win** | `2, 2, 3, 2, 2` |
| 2 | HOSP-2 | View Available Appointment Slots | 10 | **3** | 3.33 | **Quick Win** | `3, 3, 2, 3, 3` |
| 3 | HOSP-5 | Cancel Appointment & Free Slot | 9 | **3** | 3.00 | **Quick Win** | `2, 3, 3, 3, 3` |
| 4 | HOSP-7 | 24-Hour SMS / Push Reminder | 9 | **3** | 3.00 | **Quick Win** | `3, 3, 3, 3, 5` |
| 5 | HOSP-3 | Book Doctor Appointment | 10 | **5** | 2.00 | **Big Bet (Core)** | `5, 5, 3, 5, 8` |
| 6 | HOSP-8 | 2-Hour Follow-Up Reminder | 6 | **2** | 3.00 | **Quick Win** | `2, 2, 1, 2, 2` |
| 7 | HOSP-11 | Block Leave / Emergency Slots | 8 | **3** | 2.67 | **Quick Win** | `3, 3, 3, 5, 3` |
| 8 | HOSP-10 | Publish Weekly Doctor Schedule | 9 | **5** | 1.80 | **Big Bet (Core)** | `5, 5, 5, 3, 5` |
| 9 | HOSP-4 | Reschedule Upcoming Appointment | 8 | **5** | 1.60 | **Big Bet** | `3, 5, 5, 5, 5` |
| 10 | HOSP-6 | Cancellation Policy & Refund Status | 5 | **2** | 2.50 | **Fill-In** | `2, 2, 2, 3, 1` |
| 11 | HOSP-9 | Notification Channel Preferences | 4 | **2** | 2.00 | **Fill-In** | `3, 2, 2, 3, 2` |
| 12 | HOSP-12 | Walk-In Slot Override & Double-Book Guard | 6 | **5** | 1.20 | **Selective** | `5, 8, 5, 5, 8` |

## Planning Poker Round Highlight (`HOSP-3` – Book Doctor Appointment)
- **Reference Story:** `HOSP-1` (Search Doctors by Specialty & Location) = **`2 SP`**
- **Round 1 Votes:** `[5, 5, 3, 5, 8]`
- `8 SP` voter flagged DB row-level locking for the "slot already taken" concurrency race.
- `3 SP` voter overlooked transaction locking.
- Team aligned on using a unique `(doctor_id, slot_time)` DB constraint + HTTP `409 Conflict` refresh → Round 2 converged to **`5 SP`**.

## How a Story Point Differs from an Hour

| Aspect | Story Point (SP) | Hour (Time Estimate) |
|---|---|---|
| **What it measures** | Relative **size, complexity, uncertainty, and risk** combined. | Absolute wall-clock duration. |
| **Person-dependent?** | **No** — a `5 SP` story is still `5 SP` for a senior or junior dev. | **Yes** — a task taking a senior dev 2 h might take a junior dev 8 h. |
| **Precision illusion** | Uses Fibonacci gaps (`1, 2, 3, 5, 8, 13`) to reflect uncertainty on larger items. | False precision (e.g., "14.5 h") invites treating estimates as rigid deadlines. |
| **Planning use** | Drives **Sprint forecasting via team velocity** (empirical SP per Sprint). | Useful only for optional short-term task breakdowns inside Sprint Planning. |

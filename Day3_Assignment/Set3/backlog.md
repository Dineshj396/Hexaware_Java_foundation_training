# HOSP – Prioritised & Estimated Backlog (Value vs Effort)

**Project:** Hospital Appointment Booking Application (`HOSP`)  
**Prioritisation Method:** Business Value (1–10) vs Effort (Story Points) → **Value / Effort Ratio** & 2×2 Quadrant  
**Estimation:** Planning Poker Fibonacci (Reference Story: `HOSP-1` = `2 SP`)

## Prioritised Backlog Table

| Rank | Key | Epic | Story Title | Value (1–10) | Effort (SP) | V/E Ratio | Quadrant | Poker Votes | Sprint | Status |
|:---:|---|---|---|:---:|:---:|:---:|---|---|---|
| 1 | HOSP-1 | HOSP-E1 (Booking) | Search Doctors by Specialty & Location | 9 | **2** | 4.50 | **Quick Win** | `2, 2, 3, 2, 2` | Sprint 1 | Done |
| 2 | HOSP-2 | HOSP-E1 (Booking) | View Available Appointment Slots | 10 | **3** | 3.33 | **Quick Win** | `3, 3, 2, 3, 3` | Sprint 1 | Done |
| 3 | HOSP-5 | HOSP-E2 (Reschedule/Cancel) | Cancel Appointment & Free Slot | 9 | **3** | 3.00 | **Quick Win** | `2, 3, 3, 3, 3` | Sprint 1 | In Progress |
| 4 | HOSP-7 | HOSP-E3 (Reminders) | 24-Hour SMS / Push Reminder | 9 | **3** | 3.00 | **Quick Win** | `3, 3, 3, 3, 5` | Sprint 1 | In Progress |
| 5 | HOSP-3 | HOSP-E1 (Booking) | Book Doctor Appointment | 10 | **5** | 2.00 | **Big Bet (Core)** | `5, 5, 3, 5, 8` | Sprint 1 | In Review |
| 6 | HOSP-8 | HOSP-E3 (Reminders) | 2-Hour Follow-Up Reminder | 6 | **2** | 3.00 | **Quick Win** | `2, 2, 1, 2, 2` | Sprint 2 | To Do |
| 7 | HOSP-11 | HOSP-E4 (Doctor Schedule) | Block Leave / Emergency Slots | 8 | **3** | 2.67 | **Quick Win** | `3, 3, 3, 5, 3` | Sprint 2 | To Do |
| 8 | HOSP-10 | HOSP-E4 (Doctor Schedule) | Publish Weekly Doctor Schedule | 9 | **5** | 1.80 | **Big Bet (Core)** | `5, 5, 5, 3, 5` | Sprint 2 | To Do |
| 9 | HOSP-4 | HOSP-E2 (Reschedule/Cancel) | Reschedule Upcoming Appointment | 8 | **5** | 1.60 | **Big Bet** | `3, 5, 5, 5, 5` | Sprint 2 | To Do |
| 10 | HOSP-6 | HOSP-E2 (Reschedule/Cancel) | Cancellation Policy & Refund Status | 5 | **2** | 2.50 | **Fill-In** | `2, 2, 2, 3, 1` | Sprint 3 | To Do |
| 11 | HOSP-9 | HOSP-E3 (Reminders) | Notification Channel Preferences | 4 | **2** | 2.00 | **Fill-In** | `3, 2, 2, 3, 2` | Sprint 3 | To Do |
| 12 | HOSP-12 | HOSP-E4 (Doctor Schedule) | Walk-In Slot Override & Double-Book Guard | 6 | **5** | 1.20 | **Selective** | `5, 8, 5, 5, 8` | Sprint 3 | To Do |

## Value vs Effort 2×2 Matrix

| | **Low Effort (1–3 SP)** | **High Effort (5+ SP)** |
|---|---|---|
| **High Value (7–10)** | **🟢 Quick Wins (Build First)**<br>`HOSP-1`, `HOSP-2`, `HOSP-5`, `HOSP-7`, `HOSP-11` | **🔵 Big Bets (Core Architecture)**<br>`HOSP-3`, `HOSP-10`, `HOSP-4` |
| **Moderate Value (4–6)** | **🟡 Fill-Ins (Sprint 2/3)**<br>`HOSP-8`, `HOSP-6`, `HOSP-9` | **⚪ Selective (Defer if constrained)**<br>`HOSP-12` |

## Story Points Totals

| Epic | Stories | Story Points |
|---|:---:|:---:|
| HOSP-E1 – Booking | 3 | 10 SP |
| HOSP-E2 – Rescheduling and Cancellation | 3 | 10 SP |
| HOSP-E3 – Reminders | 3 | 7 SP |
| HOSP-E4 – Doctor Schedule Management | 3 | 13 SP |
| **Total Backlog Size** | **12** | **40 SP** |

| Sprint Allocation | Stories | Planned SP |
|---|:---:|:---:|
| Sprint 1 (Core Booking, Cancel & 24h Reminder) | 5 | 16 SP |
| Sprint 2 (Schedules, Leave & Reschedule) | 4 | 15 SP |
| Sprint 3 (Policy, Preferences & Walk-In) | 3 | 9 SP |
| **Total** | **12** | **40 SP** |

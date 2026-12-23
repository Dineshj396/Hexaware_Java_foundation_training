# Set 3 – Task 3: INVEST Review & Story Rewrites (Independent / Testable)

**Scenario:** Hospital Appointment Booking Application (`HOSP`)

## INVEST Matrix (All 12 Stories)

| Key | Summary | I | N | V | E | S | T | Result |
|---|---|---|---|---|---|---|---|---|
| HOSP-1 | Search Doctors | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| HOSP-2 | View Available Slots | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| HOSP-3 | Book Doctor Appointment | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| HOSP-4 | Reschedule Appointment *(Original failed **I**)* | ❌ | ✅ | ✅ | ⚠️ | ✅ | ✅ | **Rewritten** |
| HOSP-5 | Cancel Appointment & Free Slot | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| HOSP-6 | Cancellation Policy & Refund Status | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| HOSP-7 | 24-Hour SMS / Push Reminder *(Original failed **T**)* | ✅ | ✅ | ✅ | ⚠️ | ✅ | ❌ | **Rewritten** |
| HOSP-8 | 2-Hour Follow-Up Reminder | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| HOSP-9 | Notification Channel Preferences | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| HOSP-10 | Publish Weekly Doctor Schedule | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| HOSP-11 | Block Leave / Emergency Slots | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| HOSP-12 | Walk-In Slot Override & Double-Book Guard | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |

## Two Rewritten Stories

### Rewrite 1 — `HOSP-4` (Reschedule Appointment — Failed **I**ndependent)
- **Original:** *"After the cancellation refund gateway and 24-hour SMS reminder engine are live, as a patient I want to reschedule my appointment and trigger automated refund + reminder updates."*
- **Why it failed:** Hard-coupled to two separate stories (`HOSP-6` refunds and `HOSP-7` reminders), blocking independent prioritisation, development, or testing.
- **Rewritten (Passes INVEST):** *"As a patient, I want to reschedule an upcoming appointment to another open slot with the same doctor, so that I can adjust my visit without cancelling and re-entering details."* *(Updates the slot atomically; reminders/refunds react via decoupled events.)*

### Rewrite 2 — `HOSP-7` (24-Hour Reminder — Failed **T**estable)
- **Original:** *"As a patient, I want friendly and timely reminders so that I never miss a doctor visit."*
- **Why it failed:** "Friendly", "timely", and "never miss" are subjective/unmeasurable—QA cannot write a pass/fail test.
- **Rewritten (Passes INVEST):** *"As a patient, I want to receive an automated SMS/push reminder 24 hours before my appointment with doctor name, clinic location, and time, so that I remember to attend or cancel in advance."* *(Objective timing: 24 h ± 5 min, required payload fields, and delivery log status.)*

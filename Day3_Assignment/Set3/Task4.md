# Set 3 – Task 4: Given / When / Then Acceptance Criteria (Booking & Cancellation)

**Scenario:** Hospital Appointment Booking Application (`HOSP`) — includes `'slot already taken'` case.

## `HOSP-1` – Search Doctors by Specialty & Location
- **Scenario 1 (Matching Doctors Found):**
  - **Given** Dr. Meera Rao (Cardiology, City Main Branch) is active in the directory
  - **When** a patient filters by specialty `"Cardiology"` and branch `"City Main"`
  - **Then** Dr. Meera Rao appears with specialty, branch, consultation fee, and a **View Slots** button.

## `HOSP-2` – View Available Appointment Slots
- **Scenario 1 (Only Open Slots Displayed):**
  - **Given** Dr. Meera Rao has slots at `10:00`, `10:30`, and `11:00` tomorrow, and `10:30` is already booked
  - **When** a patient opens tomorrow's calendar for Dr. Meera Rao
  - **Then** `10:00` and `11:00` appear as selectable open slots, while `10:30` is marked unavailable / disabled.

## `HOSP-3` – Book Doctor Appointment *(Includes **"Slot Already Taken"** Scenario)*
- **Scenario 1 (Successful Booking):**
  - **Given** a logged-in patient selects open slot `10:00 AM` tomorrow with Dr. Meera Rao
  - **When** the patient confirms booking details and taps **Confirm Appointment**
  - **Then** the slot is atomically reserved, a unique booking ID (`APT-YYYY-XXXXX`) is shown on screen, and `10:00 AM` immediately becomes unavailable to other patients.
- **Scenario 2 (Negative — **Slot Already Taken** Race Condition):**
  - **Given** Patient A and Patient B both loaded `10:00 AM` while it was still open, and Patient A confirms `10:00 AM` one second earlier
  - **When** Patient B taps **Confirm Appointment** for that same `10:00 AM` slot
  - **Then** the server rejects Patient B's reservation with HTTP `409 Conflict`, **no duplicate booking** is created, the app displays *"Sorry, this slot was just taken. Please pick another available time."*, and the slot list refreshes immediately highlighting the next available slots.

## `HOSP-5` – Cancel Appointment & Free Slot
- **Scenario 1 (Successful Cancellation):**
  - **Given** a patient has a confirmed appointment `APT-2026-1042` scheduled for tomorrow at `11:00 AM`
  - **When** the patient taps **Cancel Appointment**, selects a reason (optional), and confirms
  - **Then** the appointment status changes to `CANCELLED`, the `11:00 AM` slot becomes immediately bookable again for other patients, and a confirmation banner is shown.
- **Scenario 2 (Past / Already-Started Appointment):**
  - **Given** an appointment start time has already passed
  - **When** the patient opens the appointment detail screen
  - **Then** the **Cancel** button is disabled with the message *"Past appointments cannot be cancelled."*

## `HOSP-6` – View Cancellation Policy & Refund Status
- **Scenario 1 (Eligible Full Refund):**
  - **Given** the hospital policy grants a 100% refund for cancellations made ≥ 12 hours before visit time
  - **When** a patient cancels a prepaid ₹500 appointment 18 hours in advance
  - **Then** the screen displays *"100% Refund (₹500) initiated — status: Processing (3–5 business days)."*

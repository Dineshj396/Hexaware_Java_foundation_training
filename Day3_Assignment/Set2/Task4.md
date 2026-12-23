# Set 2 – Task 4: Given / When / Then Acceptance Criteria (Claim Registration)

**Scenario:** Insurance Claims Portal (`INSCLM`) — includes validation failure scenario.

## `INSCLM-1` – Policyholder Authentication & Policy Lookup
- **Scenario 1 (Successful OTP Sign-In):**
  - **Given** a registered policyholder enters their valid email address and receives a 6-digit OTP
  - **When** they enter the correct OTP within 5 minutes
  - **Then** they are authenticated and shown only their own active policies (`policy number`, `type`, `coverage dates`).
- **Scenario 2 (Invalid OTP):**
  - **Given** a policyholder is on the OTP screen
  - **When** they enter an incorrect OTP three consecutive times
  - **Then** the session is temporarily locked for 15 minutes and an error explains when they can retry.

## `INSCLM-2` – Lodge New Claim (Core Form) *(Includes Validation Failure Scenario)*
- **Scenario 1 (Happy Path — Valid Claim Submission):**
  - **Given** an authenticated policyholder selects active Motor Policy `MOT-2026-4410` (valid `01-Jan-2026` to `31-Dec-2026`)
  - **When** they enter an incident date within the policy period (`10-Dec-2026`), choose type `Collision`, provide location and a 30+ character description, and click **Submit Claim**
  - **Then** the claim is persisted with status `SUBMITTED` and the user is redirected to the confirmation page.
- **Scenario 2 (Validation Failure — Future Date / Missing Required Fields):**
  - **Given** a policyholder is completing the new claim form
  - **When** they enter an incident date **in the future** (or outside the active policy coverage dates) and leave the description blank, then click **Submit Claim**
  - **Then** submission is **blocked**, no claim record is created, inline red error messages highlight *"Incident date must be on or before today and within policy coverage"* and *"Please provide at least 20 characters describing the incident"*, and valid fields remain populated.

## `INSCLM-3` – Save Claim as Draft & Resume
- **Scenario 1 (Save Draft):**
  - **Given** a policyholder has filled only the incident date and claim type on the claim form
  - **When** they click **Save as Draft**
  - **Then** the partial form is saved with status `DRAFT` and appears in the **My Drafts** list without enforcing required-field submission rules.
- **Scenario 2 (Resume Draft):**
  - **Given** a saved draft exists for `MOT-2026-4410`
  - **When** the policyholder clicks **Resume** from the dashboard
  - **Then** all previously entered fields pre-populate accurately and can be completed and submitted.

## `INSCLM-4` – Claim Number Generation & Confirmation
- **Scenario 1 (Confirmation Issued):**
  - **Given** a valid claim passes validation and is successfully stored
  - **When** the confirmation screen renders
  - **Then** a unique reference ID matching `CLM-YYYY-XXXXXX` is displayed alongside the submission timestamp, policy number, and a link to **Upload Documents**.
- **Scenario 2 (Idempotency / Double-Click Guard):**
  - **Given** a policyholder double-clicks **Submit Claim** quickly
  - **When** the server processes the request
  - **Then** the Submit button disables after the first click and only **one** claim reference ID is created.

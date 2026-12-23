# HOSP – Definition of Ready (DoR) & Definition of Done (DoD) Checklist

**Project:** Hospital Appointment Booking Application (`HOSP`)  
**Policy:** Mandatory quality gates pinned to the `HOSP` JIRA board (8 checklist items each).

---

## Definition of Ready (DoR) — 8 Checklist Items
*A story enters a Sprint during Sprint Planning only when all 8 checks pass:*

- [ ] **1. Clear User Story Format:** Written in `As a / I want / so that` format naming a real persona (Patient, Clinic Admin, Receptionist).
- [ ] **2. INVEST Compliant:** Verified Independent, Negotiable, Valuable, Estimable, Small (≤ 8 SP), and Testable.
- [ ] **3. Testable Acceptance Criteria:** Given / When / Then scenarios documented, including edge/concurrency cases (e.g., slot already taken).
- [ ] **4. Team-Estimated:** Sized via Planning Poker using Fibonacci story points with consensus reached by Developers.
- [ ] **5. Prioritised with Value Score:** Business Value (1–10), Value/Effort ratio, and backlog rank assigned by the Product Owner.
- [ ] **6. UI / UX Designs Linked:** Wireframes or mobile screen flows attached for any patient- or staff-facing interface change.
- [ ] **7. Dependencies Identified & Clear:** External gateways (SMS/push provider, hospital EHR/schedule API) or predecessor stories are confirmed available.
- [ ] **8. Compliance & Privacy Reviewed:** Patient PII / medical scheduling data handling rules (consent, retention, masking) flagged upfront.

---

## Definition of Done (DoD) — 8 Checklist Items
*A story moves to **`Done`** and enters the Sprint Increment only when all 8 checks pass:*

- [ ] **1. All Acceptance Criteria Passed:** Every Given / When / Then scenario (including negative/race-condition cases) verified on staging.
- [ ] **2. Peer Code Review Completed:** Pull Request approved by at least one teammate; all review comments resolved and merged cleanly.
- [ ] **3. Automated Tests Green:** Unit, API integration, and concurrency tests pass in CI with ≥ 80% coverage on newly added/modified code.
- [ ] **4. Patient Data Security Verified:** Zero Critical/High SAST or dependency issues; TLS in transit, encrypted storage, and no PII written to logs.
- [ ] **5. Mobile UX & Accessibility Verified:** Tested on Android & iOS target viewports with readable font sizes, contrast, and clear error banners.
- [ ] **6. Deployed to Staging Environment:** Successfully deployed via CI/CD and smoke-tested with synthetic doctor/patient schedules.
- [ ] **7. Documentation & Runbooks Updated:** API docs (OpenAPI), notification templates, and support notes updated to reflect the change.
- [ ] **8. Zero Open Critical/Major Defects:** No Sev-1 or Sev-2 bugs remain open; PO has accepted the working demo in staging or Sprint Review.

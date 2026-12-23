# Set 2 – Task 5: Sprint Review Agenda & Demonstration Script

**Timebox:** 60 minutes (end of 8-day Sprint) · **Attendees:** PO, SM, Developers, Airline Ops Lead, Customer Support Rep.

## Sprint Review Agenda
| Time | Slot | Owner | Purpose |
|---|---|---|---|
| 00–05 min | Welcome & Sprint Goal Recap | Product Owner | Restate goal & committed `32 SP` vs completed status (`24 SP` Done; `AIR-3` flagged). |
| 05–35 min | Live Staging Demo (AC-by-AC) | Developers | Walk through Done stories using realistic test PNRs. |
| 35–45 min | Blocked Dependency Transparency (`IMP-01`) | Scrum Master + PO | Show WireMock evidence for `AIR-3`, vendor ETA, and next-sprint recommendation. |
| 45–55 min | Stakeholder Feedback & Q&A | All | Capture UX tweaks, copy changes, and priority shifts. |
| 55–60 min | Next Sprint Outlook | Product Owner | Preview refined top stories (`AIR-8A`, `AIR-8B`, `AIR-9`, `AIR-11`). |

## Demonstration Script (Mapped to Acceptance Criteria)

| Step | Story | Action Shown on Staging | Expected Outcome (Acceptance Criteria) |
|:---:|---|---|---|
| 1 | `AIR-1` | Enter valid PNR `HX492A` + last name `"Sharma"`; then try wrong last name. | Valid lookup shows flight & passenger; invalid combo shows clear inline error without leaking data. |
| 2 | `AIR-2` | Open seat map; pick open window seat `14A`; verify occupied seat `14B` is disabled. | `14A` reserves smoothly; occupied seat cannot be clicked. |
| 3 | `AIR-5` | Add `1 × 15 kg` checked bag. | Order summary updates dynamically with exact fee line. |
| 4 | `AIR-6` | Choose `VGML` (Vegetarian) meal preference. | Saved preference reflects on passenger check-in summary. |
| 5 | `AIR-4` | Complete check-in → click **Download Boarding Pass**. | Renders PDF & scannable QR code with flight, gate placeholder, seat `14A`, and meal `VGML`. |
| 6 | `AIR-7` | Open staging inbox / SMS log. | Confirmation message delivered with boarding-pass link and PNR masked appropriately. |
| 7 | `AIR-3` *(Note only)* | Show feature-flag state & WireMock test suite passing. | Clearly marked **Not Done** due to external sandbox outage (`IMP-01`); not counted in velocity. |

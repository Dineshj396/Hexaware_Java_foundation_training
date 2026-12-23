# Set 2 – Task 4: Backlog Refinement (Next Sprint's Top 5 Stories)

**Event:** Backlog Refinement (Mid-sprint, 60 min · PO + Developers + SM)

## Top 5 Candidate Stories for Next Sprint

| Key | Original Story | Initial Est. | Action in Refinement | Revised Est. |
|---|---|:---:|---|:---:|
| **AIR-8** | Group / Family Check-in (up to 9 passengers, seats, baggage & passes) | **13 SP** *(too large!)* | **Split vertically** into `AIR-8A` and `AIR-8B` below. | **5 + 5 SP** |
| **AIR-9** | Mobile Apple/Google Wallet Boarding Pass Export | 5 SP | AC tightened; wallet signing cert requested early. | **5 SP** |
| **AIR-10** | Airport Lounge Access Add-On | 3 SP | Clear, independent, ready for Sprint +1. | **3 SP** |
| **AIR-11** | Passport & Visa Details Capture (International Flights) | 5 SP | Confirmed MRZ regex rules with compliance team. | **5 SP** |
| **AIR-12** | Check-in Window Reminder (24 h before departure) | 3 SP | Reuses existing email/SMS template from `AIR-7`. | **3 SP** |

## Vertical Split of Oversized Story (`AIR-8`: `13 SP` → `5 SP + 5 SP`)
- **Original (`13 SP` — Fails *Small*):** *"As a family traveller, I want to check in up to 9 passengers together, auto-assign adjacent seats, pool baggage allowances, and download a combined boarding-pass packet."*
- **Vertical Slice 1 — `AIR-8A` (`5 SP`):** *As a family traveller, I want to select multiple passengers on the same PNR and check them in together with individual boarding passes, so that I don't repeat lookup steps.* *(End-to-end UI + API + DB + tests!)*
- **Vertical Slice 2 — `AIR-8B` (`5 SP`):** *As a family traveller, I want the seat map to highlight and assign adjacent available seats for all selected passengers on my PNR, so that my group sits together.* *(Independently deployable & testable!)*
- *(Pooled-baggage accounting deferred as a separate `3 SP` future story `AIR-8C` if validated by customer feedback.)*

# Set 1 – Task 5: MoSCoW Prioritisation, Planning Poker & Reference Story

**Scenario:** Online Grocery Delivery Application (`GROC`)  
Full backlog deliverable: [`backlog.md`](./backlog.md)

## Reference Story Selection & Justification
- **Chosen Reference Story:** **`GROC-1` – Browse by Category = `2 Story Points`**
- **Why `GROC-1` is the best anchor:**
  1. **Familiar & Low Uncertainty:** Standard category grid fed by an existing product catalog API — zero third-party integrations, no complex state transitions, no concurrency edge cases.
  2. **Small Enough for Precision:** At `2 SP`, every team member can reliably compare smaller (`1 SP`) and larger (`3`, `5`, `8 SP`) stories relative to it.
  3. **Cross-Functional Visibility:** Touches UI, API, and QA lightly, so Frontend, Backend, and QA can all gauge relative effort from the same baseline.

## Prioritised & Estimated Backlog (Planning Poker)

| Rank | Key | Epic | Story Title | MoSCoW Priority | Poker Votes (5 Devs) | Story Points | Sprint |
|---|---|---|---|---|---|---|:---:|
| 1 | GROC-1 | GROC-E1 | Browse by Category *(Ref)* | **Must Have** | `2, 2, 2, 3, 2` | **2** | Sprint 1 |
| 2 | GROC-2 | GROC-E1 | Keyword Search & Auto-Suggest | **Must Have** | `3, 3, 2, 3, 5` | **3** | Sprint 1 |
| 3 | GROC-4 | GROC-E1 | Real-Time Stock Badge | **Must Have** | `2, 3, 3, 3, 5` | **3** | Sprint 1 |
| 4 | GROC-5 | GROC-E2 | Add / Update / Remove Cart Items | **Must Have** | `3, 3, 3, 3, 3` | **3** | Sprint 1 |
| 5 | GROC-7 | GROC-E2 | Choose Delivery Time Slot | **Must Have** | `5, 5, 3, 5, 5` | **5** | Sprint 1 |
| 6 | GROC-8 | GROC-E2 | Secure Online Payment | **Must Have** | `5, 8, 8, 8, 13` | **8** | Sprint 1 |
| 7 | GROC-9 | GROC-E3 | Order Status Timeline | **Must Have** | `2, 2, 2, 1, 2` | **2** | Sprint 1 |
| 8 | GROC-3 | GROC-E1 | Dietary & Price Filters | **Should Have** | `3, 3, 3, 2, 3` | **3** | Sprint 2 |
| 9 | GROC-6 | GROC-E2 | Apply Promo Code | **Should Have** | `2, 3, 3, 5, 3` | **3** | Sprint 2 |
| 10 | GROC-11 | GROC-E3 | Substitution Approval | **Should Have** | `5, 5, 5, 8, 3` | **5** | Sprint 2 |
| 11 | GROC-12 | GROC-E3 | Digital Receipt & Delivery Proof | **Could Have** | `3, 3, 2, 3, 5` | **3** | Sprint 3 |
| 12 | GROC-10 | GROC-E3 | Live Courier Map Tracking | **Could Have** | `8, 8, 13, 8, 5` | **8** | Sprint 3 |

## MoSCoW Totals
| Category | Stories | Story Points | Share |
|---|:---:|:---:|:---:|
| Must Have | 7 | 26 SP | 54.2% |
| Should Have | 3 | 11 SP | 22.9% |
| Could Have | 2 | 11 SP | 22.9% |
| Won't Have *(this release: live picker chat, AI meal planner, voice search, multi-store split cart)* | 0 committed | 0 SP | 0.0% |
| **Total Committed Backlog** | **12** | **48 SP** | **100.0%** |

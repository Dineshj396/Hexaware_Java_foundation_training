# Set 1 – Task 4: Day 4 Mid-Sprint Change – Refund-to-Wallet Re-prioritisation

**Trigger (Day 4):** Business stakeholders request adding **`WAL-6` – Refund-to-Wallet (`5 SP`)** mid-sprint to support an upcoming merchant pilot.

## Re-prioritisation Decision Table

| Action | Story | SP | Reason |
|---|---|:---:|---|
| **Added** | `WAL-6` – Refund-to-Wallet (instant merchant refund credit to user wallet) | **+5 SP** | Time-sensitive business launch dependency; directly reuses the ledger credit service just built in `WAL-1`. |
| **Removed (Returned to Product Backlog)** | `WAL-5` – Split Bill Request with Contacts | **−5 SP** | Lowest-priority *Should Have* item; **0% started** (no wasted WIP); placed at the top of Sprint +1. |
| **Unchanged** | `WAL-1` (5), `WAL-2` (5), `WAL-3` (3 ✅), `WAL-4` (5) | **18 SP** | All *Must Have* stories remain protected to meet the core Sprint Goal. |
| **Net Sprint Commitment** | **23 SP → 23 SP** | **0 SP net** | Respects team velocity (`22.67 SP` avg) without overtime or cutting quality/DoD. |

## Who Decides?
- **Product Owner** owns **what/order** — decides whether `WAL-6` delivers more value right now than `WAL-5` and communicates the deferred date for `WAL-5` to stakeholders.
- **Developers** own **capacity/feasibility** — confirm `WAL-6` fits in `5 SP` using existing `WAL-1` credit logic and can finish by Day 10 without sacrificing the Definition of Done.
- **Scrum Master** protects the **empirical rule** — enforces a **1:1 trade-off** (no silent scope creep) and updates the Sprint Backlog transparently. *(Only the PO can cancel the Sprint entirely if the Sprint Goal becomes obsolete—here the goal remains valid.)*

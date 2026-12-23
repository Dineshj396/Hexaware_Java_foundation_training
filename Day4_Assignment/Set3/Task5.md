# Set 3 – Task 5: Start–Stop–Continue Retrospective & 3 SMART Actions

## Start – Stop – Continue Board

| 🟢 START | 🔴 STOP | 🔵 CONTINUE |
|---|---|---|
| Locking external API contracts **before** accepting dependent stories into a Sprint. | Accepting mid-sprint scope additions without immediately running a 1:1 point trade. | Reusing existing domain services (e.g., `ELN-3` completion flag for `ELN-8`). |
| Calling out 80%-complete risk stories by **Day 8** so teammates can swarm and finish. | Counting mentally "almost done" work as expected sprint output. | Clear, concise Daily Scrum blocker statements that trigger fast SM follow-up. |
| Automating contract mocks on Day 1 when cross-team APIs are involved. | Holding large `8 SP` stories open until Day 9 before opening the PR for review. | Honest velocity reporting (`22 SP` actual, zero artificial inflation). |

## Three SMART Action Items

| # | SMART Action Item | S (Specific) | M (Measurable) | A (Achievable) | R (Relevant) | T (Time-bound) | Owner |
|:---:|---|---|---|---|---|---|---|
| **1** | **API-Contract DoR Gate:** No story depending on another team enters Sprint Planning without a linked draft OpenAPI spec. | Add checkbox to Jira DoR template | 100% of external-API stories have linked spec | Template edit takes 10 min | Eliminates Day 6 blockers like `ELN-8` | Before **Sprint +1 Planning (Day 1)** | SM + PO |
| **2** | **Swarm Rule on Day 8:** Any story still In Progress on Day 8 morning gets pair/swarm priority over starting new tickets. | Visual flag in Daily Scrum | 0 unfinished `8 SP` stories roll over in Sprint +1 | Team capacity allows pairing | Prevents 80%-done carryover (`ELN-2`) | Effective **Sprint +1 Day 8** | All Developers |
| **3** | **Vertical Slice Limit:** Split any story estimated at `8 SP` into `≤ 5 SP` vertical slices during Refinement. | Mandatory Refinement check | Max story size in Sprint +1 ≤ `5 SP` | Already practiced in Set 2 | Faster feedback & smoother burndown | By **next Refinement (Mid-Sprint +1)** | PO + Tech Lead |

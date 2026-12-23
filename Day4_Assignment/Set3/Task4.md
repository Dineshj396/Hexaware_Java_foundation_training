# Set 3 – Task 4: Velocity Calculation (Handling an 80%-Done Story)

**End-of-Sprint Completed Points Table:**

| Key | Story | SP | Status at Day 10 | Counts Toward Velocity? | Points Counted |
|---|---|:---:|---|:---:|:---:|
| ELN-1 | Video Lesson Player & Progress Save | 5 | **Done (100% DoD)** | ✅ Yes | **5 SP** |
| ELN-2 | Module Quiz Engine & Auto-Grading | 8 | **80% Done** *(QA & PR pending)* | ❌ **No** | **0 SP** |
| ELN-3 | Course Completion Threshold Check | 5 | **Done (100% DoD)** | ✅ Yes | **5 SP** |
| ELN-4 | Learner Course Progress Dashboard | 5 | **Done (100% DoD)** | ✅ Yes | **5 SP** |
| ELN-7 | Email Digest Reminder | 2 | **Done (100% DoD)** | ✅ Yes | **2 SP** |
| ELN-8 | Certificate Download *(swapped in Day 6)* | 5 | **Done (100% DoD)** | ✅ Yes | **5 SP** |
| | **Total Planned** | **30 SP** | | **Actual Velocity** | **`22 SP`** |

## Velocity Calculation
```text
Completed Velocity = ELN-1 + ELN-3 + ELN-4 + ELN-7 + ELN-8
                   = 5 + 5 + 5 + 2 + 5
                   = 22 SP
```
*(NOT `22 + (0.8 × 8) = 28.4 SP`!)*

## How Partially Done Work Is Counted in Scrum
1. **Done Is Binary (0% or 100%):** Only Increments meeting **every** criterion of the **Definition of Done** count toward velocity. An 80%-done story delivers **zero shippable user value** until tested, reviewed, and deployed.
2. **No Partial Credit:** Awarding `6.4 SP` inflates velocity, hides remaining QA/integration risk, and causes systematic over-commitment in future sprints.
3. **What Happens to `ELN-2` (`8 SP`) Next Sprint?** It returns to the Product Backlog, is re-prioritised by the PO, and the team tracks remaining effort during Sprint +1 Planning (keeping the original `8 SP` untouched when it completes in Sprint +1 so the rolling multi-sprint average stays honest!).

# Set 1 – Task 5: 10-Day Sprint Burndown & Trend Interpretation

**Committed Scope:** `23 SP` (Day 4 swap `WAL-5` ↔ `WAL-6` = net `0 SP` change)  
**Chart Deliverable:** [`burndown-chart.png`](./burndown-chart.png)

![WAL Sprint Burndown Chart](./burndown-chart.png)

## Completed Points & Remaining Work Table

| Sprint Day | Story Completed Today | Points Completed Today | Cumulative Completed | Ideal Remaining (SP) | Actual Remaining (SP) | Variance (Actual − Ideal) |
|:---:|---|:---:|:---:|:---:|:---:|:---:|
| Day 0 | *(Sprint start)* | 0 | 0 | 23.0 | 23 | 0.0 |
| Day 1 | — | 0 | 0 | 20.7 | 23 | +2.3 |
| Day 2 | `WAL-3` (History & Receipt) | 3 | 3 | 18.4 | 20 | +1.6 |
| Day 3 | — | 0 | 3 | 16.1 | 20 | +3.9 |
| Day 4 | *(Swap `WAL-5` 5 SP ↔ `WAL-6` 5 SP)* | 0 | 3 | 13.8 | 20 | +6.2 |
| Day 5 | `WAL-4` (KYC Tier-1 Gate) | 5 | 8 | 11.5 | 15 | +3.5 |
| Day 6 | — | 0 | 8 | 9.2 | 15 | +5.8 |
| Day 7 | `WAL-1` (Add Money UPI/Bank) | 5 | 13 | 6.9 | 10 | +3.1 |
| Day 8 | `WAL-2` (P2P Transfer) | 5 | 18 | 4.6 | 5 | +0.4 |
| Day 9 | — | 0 | 18 | 2.3 | 5 | +2.7 |
| Day 10 | `WAL-6` (Refund-to-Wallet) | 5 | 23 | 0.0 | **0** | **0.0** |

## Trend Interpretation
1. **Slow Early Burn (Days 0–4):** The actual line stayed above the ideal line (peaking at `+6.2 SP` variance on Day 4) due to normal story integration time, the pending webhook secret (`IMP-01`), and the Day 4 scope swap discussion.
2. **Stair-Step Pattern:** Flat plateaus (`Days 3–4`, `6`, `9`) followed by sharp vertical drops (`5 SP` on Days 5, 7, 8, 10) confirm the team only credits **Done** stories—no partial point credit.
3. **Healthy Recovery & Close (Days 5–10):** Once `IMP-01` cleared on Day 4, reusing the `WAL-1` ledger credit service accelerated `WAL-6` completion, allowing the team to land cleanly at **`0 SP` remaining on Day 10**.

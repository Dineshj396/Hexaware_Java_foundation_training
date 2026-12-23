# Set 2 – Task 5: Planning Poker Estimation, Outlier Discussion & Total Size

**Scenario:** Insurance Claims Portal (`INSCLM`) · Full backlog: [`backlog.md`](./backlog.md)

## Planning Poker Estimates (1, 2, 3, 5, 8, 13)

| Key | Epic | Story Title | Round 1 Votes | Final SP |
|---|---|---|---|:---:|
| INSCLM-1 | INSCLM-E1 | Policyholder Auth & Policy Lookup *(Ref)* | `3, 3, 2, 3, 5` | **3** |
| INSCLM-2 | INSCLM-E1 | Lodge New Claim (Core Form) | `5, 5, 5, 8, 5` | **5** |
| INSCLM-3 | INSCLM-E1 | Save Claim as Draft & Resume | `3, 2, 3, 3, 3` | **3** |
| INSCLM-4 | INSCLM-E1 | Claim Number & Confirmation | `2, 2, 1, 2, 2` | **2** |
| INSCLM-5 | INSCLM-E2 | Upload Single Claim Document | `3, 3, 5, 3, 3` | **3** |
| INSCLM-6 | INSCLM-E2 | Multi-Doc Upload & Preview | `5, 5, 3, 5, 5` | **5** |
| INSCLM-7 | INSCLM-E2 | File Validation & Virus Scan *(Outlier!)* | `3, 5, 5, 5, 13` → R2 `5` | **5** |
| INSCLM-8 | INSCLM-E2 | Replace Rejected Document | `3, 3, 2, 3, 3` | **3** |
| INSCLM-9 | INSCLM-E3 | Claim Status Dashboard | `5, 5, 5, 3, 5` | **5** |
| INSCLM-10 | INSCLM-E3 | Stage Timeline & Reviewer Notes | `3, 3, 3, 5, 3` | **3** |
| INSCLM-11 | INSCLM-E3 | Filter & Search Historical Claims | `3, 2, 2, 3, 2` | **2** |
| INSCLM-12 | INSCLM-E4 | Email on Status Change | `3, 3, 3, 3, 2` | **3** |
| INSCLM-13 | INSCLM-E4 | SMS / Push Settlement Alert | `3, 3, 5, 3, 3` | **3** |
| INSCLM-14 | INSCLM-E4 | Download Settlement Breakdown PDF | `5, 8, 5, 5, 5` | **5** |

## Outlier Discussion Record — `INSCLM-7`
- **Round 1 Votes (5 Developers):** `[3, 5, 5, 5, 13]`
- **Highest Voter (`13 SP` — Dev E):** Assumed the team had to build a custom malware quarantine dashboard, manual security-admin review queue, and on-premise scanner cluster from scratch.
- **Lowest Voter (`3 SP` — Dev A):** Assumed simple client-side file-extension & 10 MB size checks only, forgetting server-side async antivirus scanning and user feedback states.
- **Facilitated Resolution (SM + PO):** Confirmed with InfoSec that the enterprise already exposes a managed cloud antivirus API (ClamAV service). Quarantined files return a safe message (*"File blocked by security scan — please upload a clean copy"*) and log an audit event—no custom admin portal in MVP.
- **Round 2 Votes:** `[5, 5, 5, 5, 3]` → **Team Consensus: `5 Story Points`.**

## Total Backlog Size
| Epic | Stories | Story Points |
|---|:---:|:---:|
| INSCLM-E1 – Claim Registration | 4 | 13 SP |
| INSCLM-E2 – Document Upload | 4 | 16 SP |
| INSCLM-E3 – Claim Tracking | 3 | 10 SP |
| INSCLM-E4 – Settlement Notifications | 3 | 11 SP |
| **Total Backlog Size** | **14** | **50 SP** |

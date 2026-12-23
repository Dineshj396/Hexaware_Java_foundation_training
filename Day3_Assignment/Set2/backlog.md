# INSCLM – Estimated Product Backlog

**Project:** Insurance Claims Portal (`INSCLM`)  
**Scale:** Planning Poker Fibonacci (`1, 2, 3, 5, 8, 13`)  
**Reference Story:** `INSCLM-1` (`3 SP`) — familiar OTP login + read-only policy lookup.

## Estimated Backlog Table

| Rank | Key | Epic | Story Title | User Story Summary | Priority | Round 1 Votes | Final SP | Sprint | Status |
|---|---|---|---|---|---|---|:---:|---|---|
| 1 | INSCLM-1 | INSCLM-E1 (Claim Registration) | Policyholder Auth & Policy Lookup | Sign in via email/OTP and view active policies | Highest | `3, 3, 2, 3, 5` | **3** | Sprint 1 | Done |
| 2 | INSCLM-2 | INSCLM-E1 (Claim Registration) | Lodge New Claim (Core Form) | Fill out & submit incident date, type, location, description | Highest | `5, 5, 5, 8, 5` | **5** | Sprint 1 | Done |
| 3 | INSCLM-4 | INSCLM-E1 (Claim Registration) | Claim Number & Confirmation | Issue unique `CLM-YYYY-XXXXXX` ID & confirmation view | Highest | `2, 2, 1, 2, 2` | **2** | Sprint 1 | Done |
| 4 | INSCLM-3 | INSCLM-E1 (Claim Registration) | Save Claim as Draft & Resume | Persist partial claim and finish later | High | `3, 2, 3, 3, 3` | **3** | Sprint 1 | In Review |
| 5 | INSCLM-5 | INSCLM-E2 (Document Upload) | Upload Single Claim Document | Attach one PDF/JPG/PNG end-to-end | Highest | `3, 3, 5, 3, 3` | **3** | Sprint 1 | In Progress |
| 6 | INSCLM-7 | INSCLM-E2 (Document Upload) | File Validation & Virus Scan | Check MIME type, 10 MB cap & cloud AV scan *(outlier discussed)* | Highest | `3, 5, 5, 5, 13` → R2 `5` | **5** | Sprint 1 | In Progress |
| 7 | INSCLM-6 | INSCLM-E2 (Document Upload) | Multi-Doc Upload & Preview | Upload multiple files and preview/remove before confirm | High | `5, 5, 3, 5, 5` | **5** | Sprint 2 | To Do |
| 8 | INSCLM-8 | INSCLM-E2 (Document Upload) | Replace Rejected Document | Re-upload blurry/incomplete evidence flagged by adjuster | Medium | `3, 3, 2, 3, 3` | **3** | Sprint 2 | To Do |
| 9 | INSCLM-9 | INSCLM-E3 (Claim Tracking) | Claim Status Dashboard | List active claims with status badges | High | `5, 5, 5, 3, 5` | **5** | Sprint 2 | To Do |
| 10 | INSCLM-10 | INSCLM-E3 (Claim Tracking) | Stage Timeline & Reviewer Notes | Show claim stage progression and adjuster notes | Medium | `3, 3, 3, 5, 3` | **3** | Sprint 2 | To Do |
| 11 | INSCLM-12 | INSCLM-E4 (Settlement Notifications) | Email on Status Change | Send automated email for each status change | High | `3, 3, 3, 3, 2` | **3** | Sprint 2 | To Do |
| 12 | INSCLM-13 | INSCLM-E4 (Settlement Notifications) | SMS / Push Settlement Alert | Alert customer immediately when payout is decided | Medium | `3, 3, 5, 3, 3` | **3** | Sprint 3 | To Do |
| 13 | INSCLM-14 | INSCLM-E4 (Settlement Notifications) | Download Settlement Breakdown PDF | Generate PDF showing claimed, deductible & net payout | Medium | `5, 8, 5, 5, 5` | **5** | Sprint 3 | To Do |
| 14 | INSCLM-11 | INSCLM-E3 (Claim Tracking) | Filter & Search Historical Claims | Filter/search past claims by year, policy, or ID | Low | `3, 2, 2, 3, 2` | **2** | Sprint 3 | To Do |

## Totals Breakdown

| Epic | Stories | Story Points |
|---|:---:|:---:|
| INSCLM-E1 – Claim Registration | 4 | 13 SP |
| INSCLM-E2 – Document Upload | 4 | 16 SP |
| INSCLM-E3 – Claim Tracking | 3 | 10 SP |
| INSCLM-E4 – Settlement Notifications | 3 | 11 SP |
| **Total Backlog Size** | **14** | **50 SP** |

| Sprint Allocation | Stories | Planned SP |
|---|:---:|:---:|
| Sprint 1 (Intake & Safe Upload Core) | 6 | 21 SP |
| Sprint 2 (Multi-Doc, Tracking & Email) | 5 | 19 SP |
| Sprint 3 (History, SMS & PDF Breakdown) | 3 | 10 SP |
| **Total** | **14** | **50 SP** |

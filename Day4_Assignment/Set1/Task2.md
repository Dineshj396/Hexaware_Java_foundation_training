# Set 1 – Task 2: Task Breakdown with Hour Estimates (3 Selected Stories)

**Board Status:** Recorded on the Sprint Backlog (`WAL-1`, `WAL-2`, `WAL-3`).

## `WAL-1` – Add Money to Wallet via UPI / Bank Transfer (`5 SP` · `28 h` total)
| Task ID | Task Description | Owner Role | Est. Hours | Board State |
|---|---|---|:---:|---|
| WAL-1.1 | Design ledger credit API contract & idempotency key schema | Backend | 4 h | Done |
| WAL-1.2 | Implement top-up service + payment gateway callback handler | Backend | 8 h | Done |
| WAL-1.3 | Build "Add Money" screen with quick-amount chips & validation | Frontend | 6 h | In Progress |
| WAL-1.4 | Write unit & integration tests (success, failed, duplicate callback) | QA / BE | 6 h | To Do |
| WAL-1.5 | Peer code review, staging deploy & smoke test | All | 4 h | To Do |

## `WAL-2` – Peer-to-Peer Money Transfer (`5 SP` · `30 h` total)
| Task ID | Task Description | Owner Role | Est. Hours | Board State |
|---|---|---|:---:|---|
| WAL-2.1 | Atomic debit/credit DB transaction with balance check | Backend | 8 h | In Progress |
| WAL-2.2 | Recipient lookup API (mobile number / wallet ID) | Backend | 4 h | Done |
| WAL-2.3 | Build Send Money UI + confirmation PIN modal | Frontend | 8 h | To Do |
| WAL-2.4 | Automated concurrency & insufficient-balance tests | QA / BE | 6 h | To Do |
| WAL-2.5 | PR review, security check (PII masking) & staging verification | All | 4 h | To Do |

## `WAL-3` – Transaction History & Downloadable Receipt (`3 SP` · `16 h` total)
| Task ID | Task Description | Owner Role | Est. Hours | Board State |
|---|---|---|:---:|---|
| WAL-3.1 | Paginated transactions endpoint (filter by type & date) | Backend | 4 h | Done |
| WAL-3.2 | History list UI & single-transaction receipt view | Frontend | 5 h | Done |
| WAL-3.3 | PDF receipt download endpoint | Backend | 3 h | Done |
| WAL-3.4 | Unit/UI tests & staging verification | QA | 4 h | Done |

**Total Broken Down:** `28 h + 30 h + 16 h = 74 task-hours` across 14 tasks.

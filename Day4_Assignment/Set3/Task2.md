# Set 3 – Task 2: Day 6 Scope Change Impact Analysis (`Certificate Download`)

**Trigger:** On **Day 6 of 10**, the Product Owner asks for a **`Certificate Download`** feature (`ELN-8`) for an upcoming launch.

## Scope Options & Impact Assessment

| Item | SP | Decision | Rationale |
|---|:---:|---|---|
| **ELN-8 (MVP)** – Download standard PDF certificate once course is marked complete | **5 SP** | **Trade In (1:1 Swap)** | Directly serves launch headline; reuses `ELN-3` completion flag & standard server PDF template. |
| **ELN-5** – Lesson Bookmark & Notes Drawer | **−3 SP** | **Swap Out → Sprint +1** | Not yet started (`0%` WIP); does not affect Sprint Goal or launch. |
| **ELN-6** – Course Discussion Sort Toggle | **−2 SP** | **Swap Out → Sprint +1** | Lowest-priority *Could Have*; `0%` WIP. |
| **Deferred Enhancements** – Custom certificate template designer, LinkedIn share button, bulk admin export | `8–13 SP` | **Must Wait (Sprint +1 / +2)** | Too large for 4 remaining days; would shatter quality & DoD. |

## How the Sprint Goal Is Protected
1. **Zero Silent Scope Creep:** Net sprint points stay locked at **`30 SP`** (`−5 SP` out / `+5 SP` in).
2. **Protect Active Core Work:** `ELN-1`, `ELN-2`, `ELN-3`, and `ELN-4` remain untouched so the core learner journey stays intact.
3. **Fast DoR & Shared Consent:** PO writes crisp Gherkin AC for `ELN-8` immediately; Developers confirm MVP PDF fits inside the remaining 4 days without skipping unit tests, PR review, or QA.
4. **Visible Change Record:** Change logged in [`change-impact-note.md`](./change-impact-note.md) and announced to stakeholders so expectations for `ELN-5` and `ELN-6` are clear.

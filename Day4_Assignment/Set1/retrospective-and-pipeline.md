# WAL – Retrospective Actions & Half-Page CI/CD Pipeline Mapping

## Retrospective (Start / Improve / Actions)
- **What Went Well:** Smooth Day 4 1:1 trade (`WAL-5` ↔ `WAL-6`), strong reuse of `WAL-1` ledger logic, zero Sev-1/2 defects.
- **What to Improve:** Late sandbox credentials (`IMP-01`); PR review queue spike on Days 7–8.
- **Action 1 (Owner: SM + Backend Lead):** Add *"sandbox keys & test secrets verified"* to DoR before Sprint Planning. *(Due: Next Refinement)*
- **Action 2 (Owner: All Devs):** Enforce 4-hour PR review SLA and cap team WIP at 2 active stories. *(Due: Sprint +1 Day 1)*

## Definition of Done → CI/CD Build Pipeline Mapping *(Half Page)*

Every story reaching **`Done`** must pass four automated/enforced stages in the build pipeline:

```text
  [1. BUILD] ──▶ [2. TEST] ──▶ [3. REVIEW] ──▶ [4. MERGE & DEPLOY]
```

| Stage | Checks Executed | Definition of Done Link |
|---|---|---|
| **Build** | Compile source, bundle UI, verify locked dependencies, generate artifact. | Code builds reproducibly without local machine workarounds. |
| **Test** | Unit tests, API integration tests, linter/formatting, SAST & secret scan. | Automated tests green (≥ 80% new-code coverage); zero Critical/High security alerts. |
| **Review** | Branch protection requires ≥ 1 peer approval + resolved comments + green CI. | Peer-reviewed for readability, PII masking, and Acceptance Criteria match. |
| **Merge** | Squash-merge to `main`, auto-deploy to Staging, run health/smoke tests. | Potentially shippable Increment verified on shared staging environment. |

**Key Benefit:** Moving manual DoD checks into pipeline gates prevents human shortcuts under deadline pressure—if a test or scan fails, the ticket *cannot* be merged or marked **Done**.

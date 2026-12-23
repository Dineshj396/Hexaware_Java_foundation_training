# Set 1 – Task 6: Sprint Retrospective & DoD-to-Pipeline Mapping

Full standalone deliverable: [`retrospective-and-pipeline.md`](./retrospective-and-pipeline.md)

## Sprint Retrospective Summary

### What Went Well
- Handled the Day 4 `WAL-6` refund swap calmly via a transparent 1:1 trade (`WAL-5` moved to Sprint +1) with zero overtime.
- Reusing `WAL-1`'s idempotent credit service saved ~6 hours on `WAL-6`.
- Zero Sev-1/2 defects escaped to staging review.

### What to Improve
- External sandbox credentials (`IMP-01`) weren't confirmed before Sprint Planning, delaying Day 3 integration testing.
- PR reviews queued up on Day 7–8 because 2 large stories finished at the same time.

### Two Action Items (With Owners & Due Dates)
1. **Pre-Sprint Environment Readiness Check:** Add a mandatory *"API keys / sandbox credentials active"* line to Refinement/DoR before Sprint Planning. **Owner:** Scrum Master + Backend Lead · **Target:** Next Refinement (Day 1 of Sprint +1).
2. **Same-Day PR Review SLA:** Set a 4-working-hour PR review target and keep WIP capped at 2 stories per team. **Owner:** All Developers (tracked in Daily Scrum) · **Target:** Effective immediately in Sprint +1.

## Mapping Definition of Done → CI/CD Build Pipeline

| Pipeline Stage | Automated / Manual Gate | DoD Criterion Enforced | Failure Action |
|---|---|---|---|
| **1. Build** | `mvn clean compile` / frontend bundle + dependency lock check | Compiles cleanly with zero unresolved dependencies or warnings breaking build. | Stop pipeline; notify author immediately. |
| **2. Test** | Unit tests, integration tests (Testcontainers), lint & SAST scan | ≥ 80% coverage on new code; all negative/concurrency tests green; zero Critical/High vulnerabilities. | Block merge; print failing report. |
| **3. Review** | GitHub Pull Request (≥ 1 peer approval, required status checks) | Code style, PII masking, error handling & AC traceability verified by teammate. | Merge button disabled until approved. |
| **4. Merge** | Squash-merge to `main` → auto-deploy to Staging + smoke tests | Working Increment deployed & smoke-tested; ready for PO Sprint Review. | Roll back staging tag on smoke failure. |

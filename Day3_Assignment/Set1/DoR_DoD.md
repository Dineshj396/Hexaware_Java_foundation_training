# GROC – Definition of Ready (DoR) & Definition of Done (DoD)

**Project:** Online Grocery Delivery Application (`GROC`)  
**Scope:** Pinned policy attached to the `GROC` JIRA Scrum Board. Reviewed during every Sprint Retrospective.

---

## Definition of Ready (DoR)
*A Product Backlog Item (story) may only enter Sprint Planning / a Sprint when **every** item below is satisfied:*

- [ ] **User Story Format:** Written clearly in `As a / I want / so that` format with an identifiable user persona and measurable value.
- [ ] **INVEST Verified:** Confirmed Independent, Negotiable, Valuable, Estimable, Small (≤ 8 SP; fits comfortably in one 2-week Sprint), and Testable.
- [ ] **Acceptance Criteria Attached:** Concrete **Given / When / Then** scenarios covering at least one happy path and key edge/negative cases.
- [ ] **Estimated by the Team:** Sized in Fibonacci story points via Planning Poker consensus by the Developers.
- [ ] **Prioritised by the PO:** Assigned a MoSCoW label and ordered rank in the Product Backlog.
- [ ] **Dependencies Cleared:** External APIs (e.g., Payment Gateway, Inventory Feed), credentials, or blocking stories are identified and resolved or scheduled first.
- [ ] **UX / Design Ready:** Wireframes, mock-ups, or copy specs (if UI-facing) are linked on the JIRA ticket and reviewed by the team.

---

## Definition of Done (DoD)
*A story may only be moved to **`Done`** on the JIRA board and included in the Sprint Increment when **every** item below is satisfied:*

- [ ] **Acceptance Criteria Passed:** All Given / When / Then scenarios verified and signed off by QA (and Product Owner where needed).
- [ ] **Code Complete & Peer Reviewed:** Code committed to the main branch via Pull Request with at least one peer approval and zero unresolved review comments.
- [ ] **Automated Tests Passing:** Unit and integration tests written for new logic; CI pipeline reports ≥ 80% line coverage on modified modules with 0 failing tests.
- [ ] **Static Analysis & Security Clean:** Linting passes; no new Critical/High vulnerabilities flagged by SAST / dependency scan; no secrets committed.
- [ ] **UI & Accessibility Checked:** Verified on target mobile/desktop viewports with readable contrast, keyboard navigation, and accurate error messages.
- [ ] **Deployed to Staging:** Build successfully deployed and smoke-tested on the shared staging environment with realistic test grocery data.
- [ ] **Documentation Updated:** API contracts (OpenAPI/Swagger), README notes, or runbook entries updated where behaviour changed.
- [ ] **No Open Critical/Major Defects:** Zero Severity-1 or Severity-2 bugs remain open against the story; minor deferred items are logged as new backlog tickets.

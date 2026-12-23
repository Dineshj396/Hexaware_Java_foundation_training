# INSCLM – Definition of Done (DoD)

**Project:** Insurance Claims Portal (`INSCLM`) · **Board Attachment:** Pinned on JIRA Scrum Board

A story may transition from **`In Review`** to **`Done`** **only** when every checklist item below is satisfied:

- [ ] **Acceptance Criteria Verified:** All Given / When / Then scenarios pass on staging, including negative/validation failure cases.
- [ ] **Peer Code Review Approved:** Pull Request reviewed and approved by at least 1 other developer; all comments resolved.
- [ ] **Automated Test Suite Green:** Unit and API/UI integration tests added and passing in CI with ≥ 80% coverage on changed code.
- [ ] **Security & Compliance Scan Clean:** SAST, dependency scan, and OWASP checks pass with zero Critical/High issues; PII/claim data masked in logs and encrypted at rest/in transit.
- [ ] **Audit Logging Present:** Sensitive claim actions (submit, upload, reject, settle) record actor ID, timestamp, and correlation ID.
- [ ] **Cross-Browser & Accessibility Checked:** Verified on Chrome, Edge, and mobile viewport with WCAG 2.1 AA contrast and clear inline validation messages.
- [ ] **Deployed to Staging & Smoke-Tested:** Latest build deployed cleanly via CI/CD with synthetic policy test data.
- [ ] **Documentation Updated & No Sev-1/2 Bugs:** API spec, DoD evidence link, and release note updated; zero Critical/Major open defects.

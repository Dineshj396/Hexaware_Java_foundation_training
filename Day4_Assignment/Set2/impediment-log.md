# AIR – Impediment Log Deliverable

| ID | Story | Description | Impact | Owner | Escalation Path | Expected Resolution | Mitigation / Status |
|---|---|---|---|---|---|---|---|
| **IMP-01** | `AIR-3` (`8 SP`) | Payment-gateway sandbox returns HTTP `503 Service Unavailable`. | Blocks live auth/capture verification (`25%` of sprint scope). | Scrum Master | Vendor Support → Eng Manager → Vendor TAM / Backup Key | 24–36 h (Day 5 PM) | **Open — Mitigated** with OpenAPI WireMock stub + feature-flag contingency (`enablePaidUpgrades=false`). |
| **IMP-02** | `AIR-6` (`3 SP`) | Updated airline meal-code reference list pending from Ops. | Delays final dropdown labels & QA validation. | Product Owner | PO → Airline Catering Ops Lead | 1 business day | **Open — Low Risk** |

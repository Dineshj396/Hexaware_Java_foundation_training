# Set 2 – Task 3: Impediment Log & Scrum Master Removal Plan

**Mid-Sprint Event:** The external payment-gateway sandbox required for **`AIR-3` (Paid Seat Upgrade, `8 SP`)** became unavailable mid-sprint.

## Impediment Log (`IMP-01`)

| Field | Detail |
|---|---|
| **Impediment ID** | `IMP-01` |
| **Logged Date / Reporter** | Sprint Day 4 · Backend Lead (`AIR-3`) |
| **Description** | Vendor payment-gateway sandbox (`sandbox.paygateway.example`) returns HTTP `503 Service Unavailable`, blocking live authorization/capture testing for paid seat upgrades (`AIR-3`). |
| **Impact** | **High** — `8 SP` (`25%` of Sprint commitment) cannot complete real-sandbox DoD verification; end-to-end upgrade demo is at risk if unresolved. |
| **Owner** | **Scrum Master** *(facilitates resolution; does not code the fix)* |
| **Escalation Path** | 1. Vendor Support Ticket (Day 4, 2 h SLA) → 2. Engineering Manager → 3. Vendor Technical Account Manager (TAM) / Secondary QA Merchant Key (Day 5 AM). |
| **Expected Resolution** | Sandbox restored within **24–36 hours** (Day 5 PM); fallback mock testing unblocks dev progress immediately on Day 4. |
| **Status** | **Open — Mitigated (WireMock active)** |

## How the Scrum Master Removes the Impediment
1. **Immediate Triage & Protection:** Confirms exact failing endpoint & error log with Backend Lead in a 10-minute huddle, then logs `IMP-01` visibly on the Sprint board so stakeholders see the risk immediately.
2. **Keep Team Flowing (Unblock Safely):** Facilitates pairing to stand up a contract-accurate **WireMock stub** matching the gateway's OpenAPI spec so UI, error states (declined/timeout), and unit/integration tests continue without waiting idle.
3. **External Escalation:** Opens a Priority-1 vendor ticket and escalates through the Engineering Manager to the Vendor TAM, requesting either ETA or access to a backup EU/US sandbox tenant.
4. **Daily Re-check & Contingency:** Updates the team daily. If the sandbox is still down on Day 7, collaborates with the PO to **feature-flag `AIR-3`** behind `enablePaidUpgrades=false` and move live-gateway verification cleanly into Sprint +1 (zero false "Done" credit).
5. **Prevent Recurrence (Retro Input):** Flags contract-test + sandbox health monitoring as a Retrospective discussion item.

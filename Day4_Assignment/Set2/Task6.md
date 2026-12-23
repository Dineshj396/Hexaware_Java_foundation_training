# Set 2 – Task 6: Written Async Stand-up & Comparison vs Live Stand-up

**Distributed Team Time Zones:** India (`IST · UTC+5:30`) & US East (`EST · UTC-5:00` — 10.5 h gap).  
**Format:** Posted daily in `#airchk-standup` Slack/Teams thread by **09:30 local start time**; SM summarises cross-zone blockers before overlap window.

## Sample Written Asynchronous Stand-up (Day 5)

> **@Dinesh (Backend · IST · 09:20 IST)**  
> - **Yesterday:** Built WireMock stub for payment gateway matching OpenAPI contract; all `AIR-3` negative/timeout tests pass locally against stub.  
> - **Today:** Complete `AIR-1` edge-case hardening (cancelled PNR message) and pair-review Priya's `AIR-4` PDF generator PR.  
> - **Blockers:** `IMP-01` (vendor sandbox `503`) still active — Vendor TAM call scheduled with SM for 19:00 IST / 08:30 EST.
>
> **@Priya (Frontend · IST · 09:25 IST)**  
> - **Yesterday:** Finished `AIR-4` QR boarding-pass layout and mobile print styles; PR #48 open.  
> - **Today:** Wire `AIR-5` baggage add-on summary panel and fix contrast warning on `AIR-2` disabled seats.  
> - **Blockers:** None.
>
> **@Alex (QA · EST · 09:05 EST)**  
> - **Yesterday:** Executed full staging regression for `AIR-1` and `AIR-2` — both passed AC and moved to **Done**.  
> - **Today:** Test `AIR-4` QR readability on iOS/Android cameras and draft `AIR-3` sandbox smoke script so we're ready the minute vendor returns.  
> - **Blockers:** Need updated `AIR-6` meal-code list from Airline Ops (tagged PO in `#airchk-ops`).

## Written Async vs Live Stand-up Comparison

| Dimension | Written Async Stand-up | Live Synchronous Stand-up |
|---|---|---|
| **Time-Zone Friendliness** | **High** — no one joins at midnight; protects deep work. | **Low** — forces inconvenient early/late calls across 10.5 h gap. |
| **Written Audit Trail** | **Built-in** — searchable thread makes blockers (`IMP-01`) easy to track. | **Low** — relies on someone manually taking notes. |
| **Problem-Solving Speed** | **Slower** — clarifying questions take hours across zones. | **Instant** — misunderstandings resolved in 30 seconds. |
| **Engagement / Signal** | Risk of copy-paste status updates if unfacilitated. | Higher energy, empathy, and spontaneous pairing. |

**Best Practice for Distributed Teams:** Run **async stand-up daily** + **2 short live overlap huddles/week** (e.g., 19:00 IST / 08:30 EST Tue & Thu) purely to resolve blockers and design decisions quickly.

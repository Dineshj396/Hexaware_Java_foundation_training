# Set 1 – Task 1: Product Vision & Scrum Roles

**Scenario:** Online Grocery Delivery Application (`GROC`)

## Product Vision Statement

> **For** busy households and urban shoppers served by our regional supermarket chain,  
> **who** need a fast, reliable way to buy fresh groceries without standing in store queues,  
> **the** FreshCart Online Grocery Delivery App  
> **is a** mobile-first ordering and home-delivery platform  
> **that** lets customers browse real-time store inventory, check out effortlessly, and track doorstep deliveries live.  
> **Unlike** walk-in shopping or third-party marketplaces with inflated mark-ups and poor stock accuracy,  
> **our product** connects directly to local store shelves for same-day delivery at exact in-store prices with transparent substitution control.

## Three Scrum Roles & One Anti-Pattern Each

| Scrum Role | Accountability | Assigned Persona | Common Anti-Pattern | Impact & Remediation |
|---|---|---|---|---|
| **Product Owner (PO)** | Maximises product value; owns and orders the Product Backlog; aligns stakeholders on the Product Goal. | Retail Digital Product Manager | **The Absentee / Proxy PO** — Rarely attends Refinement or Sprint Review, delegating answers to a Business Analyst who lacks decision authority. | **Impact:** Developers block mid-sprint waiting for sign-off and build the wrong features.<br>**Fix:** Block recurring calendar time for Refinement & Review; empower the PO to make priority calls directly. |
| **Scrum Master (SM)** | Coaches the team on Scrum theory and practices; facilitates events when requested; removes organisational impediments. | Agile Coach / Delivery Lead | **The Jira Secretary / Project Manager** — Spends the Daily Scrum interrogating individuals for % complete, assigns tickets personally, and runs status meetings. | **Impact:** Team loses self-management, hides blockers, and stops raising process issues.<br>**Fix:** Let Developers own the Sprint Backlog; shift SM focus to coaching, flow metrics, and removing cross-team blockers. |
| **Developers** | Cross-functional builders (FE, BE, Mobile, QA, UX) who turn Sprint Backlog items into a Done Increment every Sprint. | 2 Mobile/Web, 2 Backend, 1 QA, 1 UX Designer | **The Mini-Waterfall / Siloed Dev** — Backend writes APIs in Week 1, Frontend waits until Week 2, and QA receives a batch of tickets on the final two days. | **Impact:** Unfinished stories roll over and defects pile up at Sprint end.<br>**Fix:** Swarm on highest-priority stories end-to-end; limit Work in Progress (WIP); build automated tests inside each story. |

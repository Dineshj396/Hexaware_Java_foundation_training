# Scrum Roles, Events & Artifacts – One-Page Note (`INSCLM`)

**Programme:** Insurance Claims Portal (`INSCLM`) · **Cadence:** 2-Week Sprints

---

## 1. Scrum Accountabilities (Roles)

| Role | Who on `INSCLM` | Core Accountability | Key Decision Authority |
|---|---|---|---|
| **Product Owner** | Head of Digital Claims | Defines Product Goal, orders backlog by customer value & compliance risk, accepts working increments. | **What** we build and **in what order**. |
| **Scrum Master** | Agile Delivery Lead | Coaches team in Scrum, shields team from mid-sprint interruptions, removes cross-team blockers (e.g., InfoSec / API access). | **Process health** & impediment resolution. |
| **Developers** | 2 FE, 2 BE, 1 QA, 1 UX/Security Liaison | Design, code, test, scan, and deploy vertical slices meeting the Definition of Done every Sprint. | **How** work is built and **how much** fits in a Sprint. |

---

## 2. Scrum Events (Timeboxed for a 2-Week Sprint)

| Event | Timebox | Purpose in `INSCLM` | Output / Outcome |
|---|---|---|---|
| **Sprint Planning** | ≤ 4 hrs | Agree Sprint Goal (e.g., *"Policyholders can lodge a validated claim and upload 1 scanned file"*), pull Ready stories, plan execution. | Sprint Goal + Sprint Backlog |
| **Daily Scrum** | 15 min | Developers inspect progress toward Sprint Goal, sync handoffs, surface blockers (e.g., AV API key delay). | Adjusted daily plan |
| **Sprint Review** | ≤ 2 hrs | Live demo of Done stories on staging to claims adjusters, legal/compliance & stakeholders; gather feedback. | Updated Product Backlog |
| **Sprint Retrospective** | ≤ 1.5 hrs | Inspect people, process, tools & DoD (e.g., tighten validation tests, reduce review turnaround). | 1–2 concrete improvement actions |
| *(Ongoing)* **Refinement** | ~10% capacity | Split big stories vertically, write Gherkin AC, run Planning Poker before Sprint Planning. | Ready backlog items |

---

## 3. Scrum Artifacts & Their Commitments

| Artifact | Commitment | How It Is Used in `INSCLM` |
|---|---|---|
| **Product Backlog** | **Product Goal** | Ordered list of `INSCLM-1` to `INSCLM-14` toward *"Launch a self-service claims portal cutting intake time by 60%."* |
| **Sprint Backlog** | **Sprint Goal** | The subset pulled into the active Sprint (e.g., 21 SP in Sprint 1) plus task-level plan on the JIRA board (`To Do → In Progress → In Review → Done`). |
| **Increment** | **Definition of Done (DoD)** | Working, security-scanned, staging-deployed portal slice that passes every item in [`DoD.md`](./DoD.md)—only truly Done work counts toward velocity. |

> **Core Principle (Empiricism):** Transparency (visible JIRA board + DoD) enables Inspection (Daily Scrum, Review, Retro), which drives Adaptation (re-ordering the backlog & tuning team practices every two weeks).

# Set 2 – Task 1: Team Capacity Computation & Commitment

**Scenario:** Airline Web Check-in (`AIR`) — 6 team members, 8 working days, 70% focus factor.

## Capacity Formula
```text
Capacity = Team Members × Working Days × Focus Factor
         = 6 × 8 × 0.70
         = 33.6 ideal person-days
```

- **Why 70% focus factor?** The remaining 30% realistically covers Scrum ceremonies, PR reviews, email/support pings, production triage, and ad-hoc collaboration.

## Commitment Decision
- Using the team's baseline calibration (`~1 SP per ideal person-day` → upper ceiling `33.6 SP`), the team **commits to `32 SP`**.
- **Why `32 SP` instead of `33–34 SP`?** Leaves a small **`1.6 SP` (~5%) buffer** for integration risk with the external airline payment-gateway sandbox and avoids brittle over-commitment.

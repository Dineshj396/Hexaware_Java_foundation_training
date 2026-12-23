# Set 3 – Task 6: How Automation Supports the Definition of Done

**Short Note (`ELN` – E-Learning Platform):**

A Definition of Done (DoD) only protects quality if the team actually enforces it—even under launch pressure like the Day 6 `Certificate Download` request. **Engineering automation** turns DoD items from slow, error-prone manual checklists into fast, repeatable gates:

- **Unit & Integration Tests:** Run automatically on every Pull Request to verify core logic (quiz grading thresholds, completion rules, certificate eligibility, and negative cases) in seconds—catching regressions before QA even starts manual testing.
- **Linting & Formatting (`Checkstyle`, `ESLint`, `Prettier`):** Enforce consistent style, catch unused variables and risky patterns automatically, and keep PR reviews focused on business logic rather than whitespace nitpicks.
- **CI/CD Pipeline (Build → Scan → Test → Deploy):** Compiles cleanly, runs SAST/dependency security scans, blocks merges on failing checks, and deploys every green commit directly to staging—meaning a story moved to **`Done`** is **genuinely shippable**, not just "works on my laptop."

**Bottom Line:** Automation gives the team confidence to accept legitimate mid-sprint trade-offs safely, keeps velocity honest, and cuts manual regression work every Sprint.

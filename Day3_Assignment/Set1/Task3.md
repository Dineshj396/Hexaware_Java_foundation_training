# Set 1 – Task 3: INVEST Checklist Review & Story Rewrites

**Scenario:** Online Grocery Delivery Application (`GROC`)

Legend: ✅ Pass · ⚠️ Partial / Minor note · ❌ Fail (rewritten below)

## INVEST Evaluation (All 12 Stories)

| Key | Story Summary | I | N | V | E | S | T | Result | Notes |
|---|---|---|---|---|---|---|---|---|---|
| GROC-1 | Browse by Category | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Pass** | Self-contained catalog browsing slice. |
| GROC-2 | Keyword Search & Auto-Suggest | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Pass** | Clear value and testable response time/results. |
| GROC-3 | Dietary & Price Filters | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Pass** | Can be delivered independently on top of product listing API. |
| GROC-4 | Real-Time Stock Badge | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Pass** | Clear testable states (In/Low/Out of Stock). |
| GROC-5 | Add / Update / Remove Cart Items | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Pass** | Standard core cart CRUD flow. |
| GROC-6 | Apply Promo Code | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Pass** | Independently testable with valid/invalid/expired codes. |
| GROC-7 | Choose Delivery Time Slot | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Pass** | Clear slot capacity and window selection. |
| GROC-8 | Secure Online Payment *(Original draft failed)* | ✅ | ❌ | ✅ | ⚠️ | ❌ | ❌ | **Rewritten** | Original prescribed exact SDK, bundled refunds & invoices (too big), and said "securely" without testable checks. |
| GROC-9 | Order Status Timeline | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Pass** | Focused read-only status tracker. |
| GROC-10 | Live Courier Map Tracking | ✅ | ✅ | ✅ | ✅ | ⚠️ | ✅ | **Pass** | Largest story (8 SP) but still fits inside a 2-week sprint. |
| GROC-11 | Substitution Approval *(Original draft failed)* | ❌ | ✅ | ✅ | ⚠️ | ❌ | ❌ | **Rewritten** | Original depended on a separate chat microservice and was not independently testable. |
| GROC-12 | Digital Receipt & Delivery Proof | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Pass** | Clear deliverable: photo proof + PDF receipt. |

## Two Rewritten Stories

### Rewrite 1 — `GROC-8` (Secure Online Payment)
- **Original (Failed N, S, T):** *"As a shopper, I want the app to integrate Stripe v3 SDK to securely process cards, UPI, wallets, split payments, and automated refunds, so that checkout works seamlessly."*
- **Why it failed:**
  - **N (Negotiable):** Locked the team into a specific vendor/SDK (`Stripe v3`) instead of focusing on user outcome.
  - **S (Small):** Bundled card/UPI/wallet payment, split payments, and automated refunds into one massive story (>13 SP).
  - **T (Testable):** "Works seamlessly" and "securely" cannot be objectively verified by QA.
- **Rewritten (Passes INVEST):** *"As a shopper, I want to pay for my order using UPI, credit/debit card, or store wallet with instant confirmation, so that my order is placed safely without handling cash."* *(Refunds and split payments split into separate future backlog items; scoped to 8 SP with clear payment-gateway success/failure AC.)*

### Rewrite 2 — `GROC-11` (Out-of-Stock Substitution Approval)
- **Original (Failed I, S, T):** *"As a customer, I want a real-time in-app chat with my picker after the live tracking map and wallet refund engine are built, so that we can discuss anything missing."*
- **Why it failed:**
  - **I (Independent):** Explicitly coupled to two unrelated features (live tracking map and wallet refund engine).
  - **S (Small):** A full real-time chat system is an epic in itself.
  - **T (Testable):** "Discuss anything missing" has no crisp pass/fail outcome.
- **Rewritten (Passes INVEST):** *"As a customer, I want to approve or reject a shopper's suggested substitute item via push notification while my order is being packed, so that I receive acceptable alternatives instead of unwanted items."* *(Scoped to one-tap Approve/Reject with a 5-minute auto-timeout rule; 5 SP, independently testable.)*

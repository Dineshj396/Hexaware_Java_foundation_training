# GROC – Prioritised & Estimated Product Backlog

**Project:** Online Grocery Delivery Application (`GROC`)  
**Prioritisation:** MoSCoW (Must Have · Should Have · Could Have · Won't Have this release)  
**Estimation:** Fibonacci Story Points via Planning Poker (Reference Story: `GROC-1` = `2 SP`)

## Backlog Table

| Rank | Key | Epic | Story Title | User Story Summary | MoSCoW Priority | Poker Votes (5 Devs) | Story Points | Planned Sprint | Current Status |
|---|---|---|---|---|---|---|:---:|---|---|
| 1 | GROC-1 | GROC-E1 (Browse & Search) | Browse by Category | Browse groceries by aisle/category (Produce, Dairy, Bakery, Pantry) | **Must Have** | `2, 2, 2, 3, 2` | **2** | Sprint 1 | Done |
| 2 | GROC-2 | GROC-E1 (Browse & Search) | Keyword Search & Auto-Suggest | Search by name/brand with instant auto-suggestions | **Must Have** | `3, 3, 2, 3, 5` | **3** | Sprint 1 | Done |
| 3 | GROC-4 | GROC-E1 (Browse & Search) | Real-Time Stock Badge | Show In Stock / Low Stock / Out of Stock badge per item | **Must Have** | `2, 3, 3, 3, 5` | **3** | Sprint 1 | In Review |
| 4 | GROC-5 | GROC-E2 (Cart & Checkout) | Add / Update / Remove Cart Items | Manage item quantities and remove items from cart | **Must Have** | `3, 3, 3, 3, 3` | **3** | Sprint 1 | Done |
| 5 | GROC-7 | GROC-E2 (Cart & Checkout) | Choose Delivery Time Slot | Select an available 2-hour delivery window | **Must Have** | `5, 5, 3, 5, 5` | **5** | Sprint 1 | In Progress |
| 6 | GROC-8 | GROC-E2 (Cart & Checkout) | Secure Online Payment | Pay via UPI, card, or store wallet with instant confirmation | **Must Have** | `5, 8, 8, 8, 13` | **8** | Sprint 1 | In Progress |
| 7 | GROC-9 | GROC-E3 (Delivery Tracking) | Order Status Timeline | Track Confirmed → Packing → Out for Delivery → Delivered | **Must Have** | `2, 2, 2, 1, 2` | **2** | Sprint 1 | To Do |
| 8 | GROC-3 | GROC-E1 (Browse & Search) | Dietary & Price Filters | Filter by Organic, Vegan, Gluten-Free, and price range | **Should Have** | `3, 3, 3, 2, 3` | **3** | Sprint 2 | To Do |
| 9 | GROC-6 | GROC-E2 (Cart & Checkout) | Apply Promo Code | Enter coupon code and see instant discount calculation | **Should Have** | `2, 3, 3, 5, 3` | **3** | Sprint 2 | To Do |
| 10 | GROC-11 | GROC-E3 (Delivery Tracking) | Substitution Approval | Approve or reject picker's substitute via push notification | **Should Have** | `5, 5, 5, 8, 3` | **5** | Sprint 2 | To Do |
| 11 | GROC-12 | GROC-E3 (Delivery Tracking) | Digital Receipt & Delivery Proof | Receive drop-off photo and downloadable PDF receipt | **Could Have** | `3, 3, 2, 3, 5` | **3** | Sprint 3 | To Do |
| 12 | GROC-10 | GROC-E3 (Delivery Tracking) | Live Courier Map Tracking | View live driver location and ETA on a map | **Could Have** | `8, 8, 13, 8, 5` | **8** | Sprint 3 | To Do |

## Won't Have (This Release)
| Candidate Feature | Reason Deferred |
|---|---|
| In-app live chat with picker | One-tap substitution approval covers 90% of urgent cases; full chat adds disproportionate scope. |
| AI recipe & meal-plan cart builder | Nice-to-have innovation; deferred until post-MVP customer adoption. |
| Voice-activated grocery search | Low near-term ROI compared to core checkout and tracking reliability. |
| Multi-store split-order checkout | Complex fulfilment orchestration; MVP targets single local store fulfilment. |

## Story Points Summary

| MoSCoW Category | Stories | Story Points | Share of Backlog |
|---|:---:|:---:|:---:|
| Must Have | 7 | 26 SP | 54.2% |
| Should Have | 3 | 11 SP | 22.9% |
| Could Have | 2 | 11 SP | 22.9% |
| Won't Have (this release) | 0 committed | 0 SP | 0.0% |
| **Total Committed Backlog** | **12** | **48 SP** | **100.0%** |

| Sprint | Stories | Planned SP |
|---|:---:|:---:|
| Sprint 1 (MVP Checkout Core) | 7 | 26 SP |
| Sprint 2 (Filters, Promos & Substitutions) | 3 | 11 SP |
| Sprint 3 (Tracking Polish & Proof) | 2 | 11 SP |
| **Total** | **12** | **48 SP** |

# Set 1 – Task 4: Given / When / Then Acceptance Criteria (5 Stories)

**Scenario:** Online Grocery Delivery Application (`GROC`) — includes negative scenarios.

## 1. `GROC-2` – Keyword Search & Auto-Suggest
- **Scenario 1 (Happy Path):**
  - **Given** a shopper is on the home screen and the catalog contains "Organic Whole Milk" and "Almond Milk"
  - **When** the shopper types `"milk"` (at least 2 characters) into the search bar
  - **Then** auto-suggestions containing `"milk"` appear within 300 ms and tapping Search lists matching in-stock items sorted by relevance.
- **Scenario 2 (No Results):**
  - **Given** a shopper enters `"unicorn apples"` which matches zero catalog items
  - **When** the shopper submits the search
  - **Then** the app displays *"No items found for 'unicorn apples'"* along with suggested popular categories.

## 2. `GROC-5` – Add / Update / Remove Cart Items
- **Scenario 1 (Add & Update Quantity):**
  - **Given** a shopper views "Fresh Bananas (1 kg) – ₹60" which has stock quantity 10
  - **When** the shopper taps **Add to Cart** and increments quantity to `3`
  - **Then** the cart badge updates to `3`, the line subtotal displays `₹180`, and the cart total recalculates immediately.
- **Scenario 2 (Remove Item):**
  - **Given** the cart contains `1` pack of "Brown Bread"
  - **When** the shopper decrements quantity to `0` (or taps the trash icon)
  - **Then** "Brown Bread" is removed from the cart and the updated subtotal is shown without reloading the screen.

## 3. `GROC-6` – Apply Promo Code *(Includes Negative Scenario)*
- **Scenario 1 (Valid Promo Code):**
  - **Given** a shopper has a cart subtotal of `₹800` and promo code `FRESH10` gives 10% off orders ≥ `₹500`
  - **When** the shopper enters `FRESH10` and taps **Apply**
  - **Then** a discount line of `-₹80` is shown and the payable subtotal updates to `₹720`.
- **Scenario 2 (Negative — Expired or Below Minimum Spend):**
  - **Given** a shopper has a cart subtotal of `₹300` (or enters expired code `OLD50`)
  - **When** the shopper taps **Apply** on `FRESH10` (or `OLD50`)
  - **Then** the discount is **not** applied, the cart total remains `₹300`, and an inline error message explains either *"Minimum order of ₹500 required for FRESH10"* or *"Promo code OLD50 has expired."*

## 4. `GROC-8` – Secure Online Payment *(Includes Negative Scenario)*
- **Scenario 1 (Payment Success):**
  - **Given** a shopper has selected a delivery slot and chosen UPI payment for an order total of `₹720`
  - **When** the payment gateway returns `SUCCESS`
  - **Then** the order status changes to `CONFIRMED`, a unique order ID is displayed, and the cart is cleared.
- **Scenario 2 (Negative — Declined / Timed-Out Payment):**
  - **Given** a shopper initiates card payment for `₹720`
  - **When** the payment gateway returns `DECLINED` or times out after 30 seconds
  - **Then** no order is confirmed, the cart items and selected slot remain reserved for 10 minutes, and an actionable error banner offers **Retry Payment** or **Switch Method**.

## 5. `GROC-11` – Out-of-Stock Substitution Approval
- **Scenario 1 (Customer Approves Substitute):**
  - **Given** an order is in `PACKING` status and the requested item "Amul Butter 500g" is out of stock
  - **When** the picker suggests "Britannia Butter 500g" and the customer taps **Approve** within 5 minutes
  - **Then** the order line updates to the approved substitute and the price difference (if any) adjusts the final invoice.
- **Scenario 2 (Timeout / Customer Rejects):**
  - **Given** a substitution push notification was sent 5 minutes ago with no response (or the customer taps **Reject**)
  - **When** the 5-minute window expires
  - **Then** the unavailable item is removed from the order and an automatic refund for that item is queued back to the original payment method.

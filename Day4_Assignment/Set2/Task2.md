# Set 2 – Task 2: Sprint Goal, Selected Stories & DoR Check

## Sprint Goal
> *"Enable confirmed passengers to check in online, pick standard or upgraded seats, add baggage/meals, and download a scannable QR boarding pass on staging before launch review."*

## Selected Stories (`32 SP`) & Definition of Ready (DoR) Check

| Key | Story Summary | SP | Story Format | INVEST | Gherkin AC | Estimated | UX Linked | Deps Clear | DoR Verdict |
|---|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|---|
| **AIR-1** | Booking PNR Lookup & Passenger Verify | 5 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Ready** |
| **AIR-2** | Standard Seat Map & Free Selection | 5 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Ready** |
| **AIR-3** | Paid Seat Upgrade & Payment Capture | 8 | ✅ | ✅ | ✅ | ✅ | ✅ | ⚠️ *(sandbox flaky)* | **Ready w/ Risk*** |
| **AIR-4** | Digital Boarding Pass (QR + PDF) | 3 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Ready** |
| **AIR-5** | Extra Baggage Add-On Selection | 5 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Ready** |
| **AIR-6** | Special Meal Preference Request | 3 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Ready** |
| **AIR-7** | Check-in Confirmation Email / SMS | 3 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | **Ready** |
| | **Total Committed** | **32** | | | | | | | |

*\*Note:* Payment sandbox passed a single connectivity check on Day 0, but experienced an outage mid-sprint—logged immediately as `IMP-01` in Task 3.

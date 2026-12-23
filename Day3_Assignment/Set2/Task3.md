# Set 2 – Task 3: INVEST Review & Vertical Splitting

**Scenario:** Insurance Claims Portal (`INSCLM`)

## INVEST Matrix (All 14 Stories)

| Key | Summary | I | N | V | E | S | T | Status |
|---|---|---|---|---|---|---|---|---|
| INSCLM-1 | Auth & Policy Lookup | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| INSCLM-2 | Lodge New Claim Form | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| INSCLM-3 | Save Draft & Resume | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| INSCLM-4 | Claim Number & Confirmation | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| INSCLM-5 | Single Document Upload *(split)* | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass (after split) |
| INSCLM-6 | Multi-Doc Upload & Preview *(split)* | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass (after split) |
| INSCLM-7 | File Validation & Virus Scan *(split)* | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass (after split) |
| INSCLM-8 | Replace Rejected Document *(split)* | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass (after split) |
| INSCLM-9 | Claim Status Dashboard | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| INSCLM-10 | Stage Timeline & Notes | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| INSCLM-11 | Filter & Search Historical Claims | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| INSCLM-12 | Email on Status Change *(split)* | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass (after split) |
| INSCLM-13 | SMS/Push Settlement Alert *(split)* | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass (after split) |
| INSCLM-14 | PDF Settlement Breakdown *(split)* | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass (after split) |

## Vertical Splitting of Oversized Stories *(vs Technical-Layer Split)*

### Oversized Story A (Original: **16+ SP** — Failed **S**mall)
> *"Build the complete document upload subsystem with single/multi-file upload, preview, compression, malware scanning, and rejected-file replacement."*

| ❌ Horizontal Split (Avoided) | ✅ Vertical Split Used (UI + API + DB + Tests per Slice) |
|---|---|
| Task 1: Build DB table `claim_documents` | **`INSCLM-5` (3 SP):** Upload one PDF/JPG/PNG end-to-end (usable alone in Sprint 1). |
| Task 2: Build REST upload endpoint | **`INSCLM-6` (5 SP):** Multi-file selection, thumbnail preview & remove before submit. |
| Task 3: Build React file dropzone UI | **`INSCLM-7` (5 SP):** MIME/size guardrails + cloud antivirus scan gate. |
| Task 4: Write QA integration tests | **`INSCLM-8` (3 SP):** Adjuster rejection flag + policyholder re-upload flow. |

**Why Vertical Beats Layer Splitting:** After `INSCLM-5` alone, a customer can genuinely upload evidence and unblock adjusters—horizontal tasks deliver zero end-user value until every layer is finished.

### Oversized Story B (Original: **11–13 SP** — Failed **S**mall)
> *"Build a full omnichannel settlement notification and PDF document generation engine covering email, SMS, push alerts, and breakdown letters."*

Split vertically into three independently deployable slices:
- **`INSCLM-12` (3 SP):** Email notification on status change
- **`INSCLM-13` (3 SP):** SMS / Push alert on settlement decision
- **`INSCLM-14` (5 SP):** Downloadable PDF settlement breakdown letter

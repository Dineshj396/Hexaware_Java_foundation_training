# Set 3 – Task 3: Blocked Developer Stand-up & Scrum Master Follow-up

**Situation:** Developer (**Rohan**, Backend) is blocked on **`ELN-8` (Certificate Download)** because the **verification-QR / credential-signing API contract** from the Platform Identity team has not been published yet.

## Developer's Daily Stand-up Statement
> **Yesterday:** Finished scoping the server-side PDF certificate layout for `ELN-8` and wired the completion-eligibility check reusing `ELN-3`.  
> **Today:** Plan to integrate the signed verification URL field into the PDF footer and write unit tests using a temporary local interface adapter.  
> **Blocker:** **Blocked** on the missing **Credential Signing API contract (OpenAPI spec)** from the Platform Identity team — without the final JSON response schema and auth header format, I cannot complete integration or end-to-end QA for `ELN-8`. Risk of missing Day 10 if contract isn't confirmed within 24 hours.

## Scrum Master's Follow-up Action Plan
1. **Log Immediately:** Create `IMP-01` on the Sprint board linked to `ELN-8` (`High` impact, Owner: SM).
2. **Direct Alignment Huddle (Within 2 Hours):** Book a focused 15-minute call with Rohan and the Platform Identity Tech Lead to agree on at least the minimal draft OpenAPI schema (`certId`, `signedUrl`, `issuedAt`, auth header) and publish it in the shared API repo.
3. **Unblock in Parallel:** Facilitate setting up a mocked endpoint matching the agreed draft contract so frontend/PDF generation and unit tests keep moving immediately.
4. **Escalate If Stalled:** If no draft contract is delivered by **next morning (Day 7 AM)**, escalate via Engineering Manager to prioritize a 30-minute contract lock—and alert the PO to prepare the fallback (launch `ELN-8` MVP with internal verification ID and swap signed URL in Sprint +1).

import java.util.*;

public class Task2 {

    static class ClaimRecord {
        String recordId;
        String policyCode;
        String eventDate;

        ClaimRecord(String recordId, String policyCode, String eventDate) {
            this.recordId = recordId;
            this.policyCode = policyCode;
            this.eventDate = eventDate;
        }
    }

    static String buildCanonicalKey(String policyCode, String eventDate) {
        String normalizedPolicy = policyCode.replaceAll("\\s+", "").toUpperCase();
        String normalizedDate = eventDate.replaceAll("\\s+", "").toUpperCase();
        return normalizedPolicy + "|" + normalizedDate;
    }

    static List<String> detectDuplicateClaims(List<ClaimRecord> records) {
        List<String> alerts = new ArrayList<>();
        if (records == null || records.isEmpty()) {
            return alerts;
        }

        Map<String, String> firstSeenByKey = new HashMap<>();
        for (ClaimRecord entry : records) {
            String compositeKey = buildCanonicalKey(entry.policyCode, entry.eventDate);
            if (firstSeenByKey.containsKey(compositeKey)) {
                alerts.add(entry.recordId + " matches earlier claim " + firstSeenByKey.get(compositeKey) + " [" + compositeKey + "]");
            } else {
                firstSeenByKey.put(compositeKey, entry.recordId);
            }
        }
        return alerts;
    }

    public static void main(String[] args) {
        System.out.println("[Case 1] Empty batch -> " + detectDuplicateClaims(Collections.emptyList()));

        List<ClaimRecord> claimBatch = Arrays.asList(
            new ClaimRecord("CLM-01", "POL-1001", "2026-04-10"),
            new ClaimRecord("CLM-02", "POL-1002", "2026-04-11"),
            new ClaimRecord("CLM-03", "  pol-1001 ", "2026-04-10"),
            new ClaimRecord("CLM-04", "POL - 1002", " 2026 - 04 - 11 "),
            new ClaimRecord("CLM-05", "POL-1001", "2026-04-10"),
            new ClaimRecord("CLM-06", "POL-1003", "2026-04-12")
        );

        System.out.println("\n[Case 2] Duplicate & Format-Variant Check:");
        List<String> foundAlerts = detectDuplicateClaims(claimBatch);
        for (String msg : foundAlerts) {
            System.out.println("  [FLAGGED] " + msg);
        }

        System.out.println("\nHow HashMap Resolves Collisions:");
        System.out.println("  Keys are hashed into array buckets. If multiple keys land in the same bucket,");
        System.out.println("  HashMap chains them in a linked list (converting to a Red-Black tree beyond");
        System.out.println("  8 entries) and uses equals() to confirm exact key matches.");
    }
}

/*
output
[Case 1] Empty batch -> []

[Case 2] Duplicate & Format-Variant Check:
  [FLAGGED] CLM-03 matches earlier claim CLM-01 [POL-1001|2026-04-10]
  [FLAGGED] CLM-04 matches earlier claim CLM-02 [POL-1002|2026-04-11]
  [FLAGGED] CLM-05 matches earlier claim CLM-01 [POL-1001|2026-04-10]

How HashMap Resolves Collisions:
  Keys are hashed into array buckets. If multiple keys land in the same bucket,
  HashMap chains them in a linked list (converting to a Red-Black tree beyond
  8 entries) and uses equals() to confirm exact key matches.

Near-duplicate insurance claims can slip through when policy numbers or dates contain extra whitespace or mixed letter casing.
By stripping all spaces and uppercasing both fields into a single normalized key, identical incidents map to the same HashMap key.
This enables O(1) average-time duplicate detection while relying on HashMap bucket chaining and treeification to resolve hash collisions.
*/

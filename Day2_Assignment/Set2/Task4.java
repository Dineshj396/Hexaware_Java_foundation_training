public class Task4 {

    static void analyzeHighClaimStreak(String caseName, int[] claimCounts) {
        if (claimCounts == null || claimCounts.length == 0) {
            System.out.println(caseName + " : No data provided (streak = 0 days)");
            return;
        }

        int windowStart = 0;
        int longestRun = 0;
        int streakBegin = -1;
        int streakEnd = -1;

        for (int windowEnd = 0; windowEnd < claimCounts.length; windowEnd++) {
            if (claimCounts[windowEnd] <= 100) {
                windowStart = windowEnd + 1;
            } else {
                int spanLength = windowEnd - windowStart + 1;
                if (spanLength > longestRun) {
                    longestRun = spanLength;
                    streakBegin = windowStart;
                    streakEnd = windowEnd;
                }
            }
        }

        if (longestRun == 0) {
            System.out.println(caseName + " : Every day was <= 100 claims (streak = 0 days)");
        } else {
            System.out.println(caseName + " : Max streak = " + longestRun + " days"
                    + " [Day " + (streakBegin + 1) + " .. Day " + (streakEnd + 1) + "]");
        }
    }

    public static void main(String[] args) {
        analyzeHighClaimStreak("[Case 1] Empty Input", new int[]{});
        analyzeHighClaimStreak("[Case 2] Below Threshold", new int[]{80, 100, 95, 60});
        analyzeHighClaimStreak("[Case 3] Storm Surge Window",
                new int[]{85, 110, 125, 100, 105, 140, 155, 160, 90, 130, 130});
        analyzeHighClaimStreak("[Case 4] Equal-Length Streaks",
                new int[]{120, 130, 50, 140, 140});
    }
}

/*
output
[Case 1] Empty Input : No data provided (streak = 0 days)
[Case 2] Below Threshold : Every day was <= 100 claims (streak = 0 days)
[Case 3] Storm Surge Window : Max streak = 4 days [Day 5 .. Day 8]
[Case 4] Equal-Length Streaks : Max streak = 2 days [Day 1 .. Day 2]

To detect the longest unbroken streak of days exceeding 100 claims, I used a dynamic sliding window over the daily counts.
Whenever a day's count stays strictly above 100, the right edge advances and updates the maximum streak length and day range.
If any day falls at or below 100, the left boundary jumps past that day to start measuring the next qualifying run in O(n) time.
*/

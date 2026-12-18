import java.util.*;

public class Task5 {

    static List<String> findGiftCardMatches(int[] amounts, int budget) {
        List<String> matches = new ArrayList<>();
        if (amounts == null || amounts.length < 2) {
            return matches;
        }

        int low = 0;
        int high = amounts.length - 1;

        while (low < high) {
            int combined = amounts[low] + amounts[high];
            if (combined == budget) {
                matches.add("(" + amounts[low] + ", " + amounts[high] + ")");
                int firstVal = amounts[low];
                int secondVal = amounts[high];
                while (low < high && amounts[low] == firstVal) low++;
                while (low < high && amounts[high] == secondVal) high--;
            } else if (combined < budget) {
                low++;
            } else {
                high--;
            }
        }
        return matches;
    }

    public static void main(String[] args) {
        int[] sortedAmounts = {150, 200, 250, 250, 350, 400, 500, 600, 750, 800, 850};
        int targetValue = 1000;

        System.out.println("Available order amounts : " + Arrays.toString(sortedAmounts));
        System.out.println("Target voucher sum      : " + targetValue);
        System.out.println("Valid pairs for " + targetValue + "    : " + findGiftCardMatches(sortedAmounts, targetValue));
        System.out.println("Valid pairs for 1999    : " + findGiftCardMatches(sortedAmounts, 1999));
    }
}

/*
output
Available order amounts : [150, 200, 250, 250, 350, 400, 500, 600, 750, 800, 850]
Target voucher sum      : 1000
Valid pairs for 1000    : [(150, 850), (200, 800), (250, 750), (400, 600)]
Valid pairs for 1999    : []

Since the order totals are already arranged in ascending order, we can match pairs using the two-pointer technique.
Starting with one index at the smallest value and one at the largest, we advance the left pointer if the sum is too small or move the right pointer inward if it is too large.
When an exact match for the gift-card value is found, the pair is recorded and duplicate values are skipped so every unique pair appears once.
*/

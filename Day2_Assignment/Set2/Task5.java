import java.util.*;

public class Task5 {

    static int[] combineOrderedClaims(int[] branchOne, int[] branchTwo) {
        int lenOne = (branchOne == null) ? 0 : branchOne.length;
        int lenTwo = (branchTwo == null) ? 0 : branchTwo.length;
        int[] combined = new int[lenOne + lenTwo];

        int ptrOne = 0, ptrTwo = 0, writeIdx = 0;
        while (ptrOne < lenOne && ptrTwo < lenTwo) {
            if (branchOne[ptrOne] <= branchTwo[ptrTwo]) {
                combined[writeIdx++] = branchOne[ptrOne++];
            } else {
                combined[writeIdx++] = branchTwo[ptrTwo++];
            }
        }
        while (ptrOne < lenOne) {
            combined[writeIdx++] = branchOne[ptrOne++];
        }
        while (ptrTwo < lenTwo) {
            combined[writeIdx++] = branchTwo[ptrTwo++];
        }
        return combined;
    }

    public static void main(String[] args) {
        System.out.println("[Case 1] Two empty arrays    -> "
                + Arrays.toString(combineOrderedClaims(new int[]{}, new int[]{})));

        System.out.println("[Case 2] One empty array     -> "
                + Arrays.toString(combineOrderedClaims(new int[]{}, new int[]{201, 205, 210})));

        int[] eastOffice = {101, 105, 110, 120, 135};
        int[] westOffice = {102, 105, 115, 120, 140};
        System.out.println("[Case 3] Overlapping IDs     -> "
                + Arrays.toString(combineOrderedClaims(eastOffice, westOffice)));
    }
}

/*
output
[Case 1] Two empty arrays    -> []
[Case 2] One empty array     -> [201, 205, 210]
[Case 3] Overlapping IDs     -> [101, 102, 105, 105, 110, 115, 120, 120, 135, 140]

Because both regional claim arrays are already sorted from smallest to largest, we can merge them with two read pointers.
At each step, we compare the current elements from both offices, append the smaller ID to the output array, and advance its pointer.
Once one list finishes, any leftover IDs from the other list are copied directly, yielding a merged sorted array in linear O(n + m) time.
*/

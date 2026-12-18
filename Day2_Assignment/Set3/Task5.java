import java.util.*;

public class Task5 {

    static boolean checkSymmetricRoute(String pathText) {
        if (pathText == null || pathText.trim().isEmpty()) {
            return true;
        }

        String[] parts = pathText.trim().split("[^A-Za-z0-9]+");
        List<String> hubCodes = new ArrayList<>();
        for (String part : parts) {
            if (!part.isEmpty()) {
                hubCodes.add(part.toUpperCase());
            }
        }

        int start = 0;
        int end = hubCodes.size() - 1;
        while (start < end) {
            if (!hubCodes.get(start).equals(hubCodes.get(end))) {
                return false;
            }
            start++;
            end--;
        }
        return true;
    }

    public static void main(String[] args) {
        String[] sampleRoutes = {
            "DEL -> BOM -> HYD -> bom -> del",
            "BLR | MAA | COK | maa | BLR",
            "HYD - PNQ - AMD",
            "DEL",
            ""
        };

        System.out.println("-- Route Palindrome Verification --");
        for (String path : sampleRoutes) {
            System.out.println("  \"" + path + "\" => " + (checkSymmetricRoute(path) ? "Symmetric (Palindrome)" : "Not Symmetric"));
        }
    }
}

/*
output
-- Route Palindrome Verification --
  "DEL -> BOM -> HYD -> bom -> del" => Symmetric (Palindrome)
  "BLR | MAA | COK | maa | BLR" => Symmetric (Palindrome)
  "HYD - PNQ - AMD" => Not Symmetric
  "DEL" => Symmetric (Palindrome)
  "" => Symmetric (Palindrome)

To verify whether a delivery route forms a palindrome at the hub level, we first parse the route string into uppercase hub tokens, ignoring delimiters like arrows, pipes, or dashes.
Next, two pointers begin at the first and last hub in the list and move inward toward the center.
If any mirrored pair of hub codes differs, the method returns false immediately; otherwise, the route is symmetric.
*/

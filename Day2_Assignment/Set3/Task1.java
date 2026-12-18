import java.util.*;

public class Task1 {

    static class HubNode {
        String code;
        HubNode leftBranch, rightBranch;

        HubNode(String code) {
            this.code = code;
        }
    }

    static class HubSearchTree {
        HubNode rootHub;

        public void addHub(String code) {
            rootHub = insertHub(rootHub, code);
        }

        private HubNode insertHub(HubNode current, String code) {
            if (current == null) return new HubNode(code);
            int order = code.compareToIgnoreCase(current.code);
            if (order < 0) current.leftBranch = insertHub(current.leftBranch, code);
            else if (order > 0) current.rightBranch = insertHub(current.rightBranch, code);
            return current;
        }

        public boolean hasHub(String code) {
            HubNode cursor = rootHub;
            while (cursor != null) {
                int order = code.compareToIgnoreCase(cursor.code);
                if (order == 0) return true;
                cursor = (order < 0) ? cursor.leftBranch : cursor.rightBranch;
            }
            return false;
        }

        public int computeHeight(HubNode current) {
            if (current == null) return -1;
            return 1 + Math.max(computeHeight(current.leftBranch), computeHeight(current.rightBranch));
        }

        public void collectInorder(HubNode current, List<String> list) {
            if (current == null) return;
            collectInorder(current.leftBranch, list);
            list.add(current.code);
            collectInorder(current.rightBranch, list);
        }
    }

    public static void main(String[] args) {
        String[] balancedInput = {"HYD", "BOM", "MAA", "AMD", "DEL", "JAI", "PNQ"};
        String[] ascendingInput = {"AMD", "BOM", "DEL", "HYD", "JAI", "MAA", "PNQ"};

        HubSearchTree balancedBst = new HubSearchTree();
        for (String hub : balancedInput) balancedBst.addHub(hub);

        HubSearchTree degenerateBst = new HubSearchTree();
        for (String hub : ascendingInput) degenerateBst.addHub(hub);

        List<String> alphabeticalHubs = new ArrayList<>();
        balancedBst.collectInorder(balancedBst.rootHub, alphabeticalHubs);

        System.out.println("[Balanced Tree]");
        System.out.println("  Insert sequence : " + Arrays.toString(balancedInput));
        System.out.println("  Height          : " + balancedBst.computeHeight(balancedBst.rootHub) + " edges");
        System.out.println("  Find 'DEL'      : " + (balancedBst.hasHub("DEL") ? "Located" : "Missing"));
        System.out.println("  Find 'GOI'      : " + (balancedBst.hasHub("GOI") ? "Located" : "Missing"));
        System.out.println("  Sorted (Inorder): " + alphabeticalHubs);

        System.out.println("\n[Skewed Tree (Pre-Sorted Input)]");
        System.out.println("  Insert sequence : " + Arrays.toString(ascendingInput));
        System.out.println("  Height          : " + degenerateBst.computeHeight(degenerateBst.rootHub) + " edges (N - 1 worst case)");
        System.out.println("  Impact note     : Inserting sorted hub codes pushes every node into the right");
        System.out.println("  child, turning the BST into a linear list with O(n) search instead of O(log n).");
    }
}

/*
output
[Balanced Tree]
  Insert sequence : [HYD, BOM, MAA, AMD, DEL, JAI, PNQ]
  Height          : 2 edges
  Find 'DEL'      : Located
  Find 'GOI'      : Missing
  Sorted (Inorder): [AMD, BOM, DEL, HYD, JAI, MAA, PNQ]

[Skewed Tree (Pre-Sorted Input)]
  Insert sequence : [AMD, BOM, DEL, HYD, JAI, MAA, PNQ]
  Height          : 6 edges (N - 1 worst case)
  Impact note     : Inserting sorted hub codes pushes every node into the right
  child, turning the BST into a linear list with O(n) search instead of O(log n).

To store courier hub codes and examine how insertion order affects tree balance, I implemented a Binary Search Tree with height calculation.
A well-ordered insertion sequence keeps the height low at 2 edges, allowing fast logarithmic searches and sorted inorder output.
Conversely, inserting codes in alphabetical order forces every node to attach to the right child, degrading the tree into a skewed chain of height N - 1.
*/

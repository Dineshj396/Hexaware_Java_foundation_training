import java.util.*;

public class Task1 {

    static class ClaimNode {
        int id;
        ClaimNode leftSubtree, rightSubtree;

        ClaimNode(int id) {
            this.id = id;
        }
    }

    static class ClaimSearchTree {
        ClaimNode rootNode;

        public boolean addClaim(int id) {
            int initialCount = countNodes(rootNode);
            rootNode = insertHelper(rootNode, id);
            return countNodes(rootNode) > initialCount;
        }

        private ClaimNode insertHelper(ClaimNode current, int id) {
            if (current == null) return new ClaimNode(id);
            if (id < current.id) {
                current.leftSubtree = insertHelper(current.leftSubtree, id);
            } else if (id > current.id) {
                current.rightSubtree = insertHelper(current.rightSubtree, id);
            }
            return current;
        }

        public boolean exists(int id) {
            ClaimNode pointer = rootNode;
            while (pointer != null) {
                if (id == pointer.id) return true;
                pointer = (id < pointer.id) ? pointer.leftSubtree : pointer.rightSubtree;
            }
            return false;
        }

        public int countNodes(ClaimNode current) {
            if (current == null) return 0;
            return 1 + countNodes(current.leftSubtree) + countNodes(current.rightSubtree);
        }

        public void collectInorder(ClaimNode current, List<Integer> result) {
            if (current == null) return;
            collectInorder(current.leftSubtree, result);
            result.add(current.id);
            collectInorder(current.rightSubtree, result);
        }

        public void collectPreorder(ClaimNode current, List<Integer> result) {
            if (current == null) return;
            result.add(current.id);
            collectPreorder(current.leftSubtree, result);
            collectPreorder(current.rightSubtree, result);
        }

        public void collectPostorder(ClaimNode current, List<Integer> result) {
            if (current == null) return;
            collectPostorder(current.leftSubtree, result);
            collectPostorder(current.rightSubtree, result);
            result.add(current.id);
        }
    }

    public static void main(String[] args) {
        ClaimSearchTree emptyBst = new ClaimSearchTree();
        List<Integer> emptyList = new ArrayList<>();
        emptyBst.collectInorder(emptyBst.rootNode, emptyList);
        System.out.println("[Case 1] Empty BST -> contains(1001): " + emptyBst.exists(1001)
                + " | inorder: " + emptyList);

        ClaimSearchTree claimTree = new ClaimSearchTree();
        int[] incomingIds = {1050, 1020, 1080, 1010, 1035, 1065, 1095, 1035};
        for (int claimNum : incomingIds) {
            boolean wasAdded = claimTree.addClaim(claimNum);
            if (!wasAdded) {
                System.out.println("[Notice] Ignored duplicate Claim ID: " + claimNum);
            }
        }

        List<Integer> preList = new ArrayList<>();
        List<Integer> inList = new ArrayList<>();
        List<Integer> postList = new ArrayList<>();
        claimTree.collectPreorder(claimTree.rootNode, preList);
        claimTree.collectInorder(claimTree.rootNode, inList);
        claimTree.collectPostorder(claimTree.rootNode, postList);

        System.out.println("\n[Case 2] Populated Claim BST");
        System.out.println("  Lookup #1065 -> " + (claimTree.exists(1065) ? "Present" : "Absent"));
        System.out.println("  Lookup #9999 -> " + (claimTree.exists(9999) ? "Present" : "Absent"));
        System.out.println("  Preorder  (Root -> L -> R) : " + preList);
        System.out.println("  Inorder   (L -> Root -> R) : " + inList);
        System.out.println("  Postorder (L -> R -> Root) : " + postList);
        System.out.println("\nWhy Inorder is Sorted: Every left child is smaller than its parent and every right");
        System.out.println("child is larger, so visiting Left -> Root -> Right yields IDs in ascending order.");
    }
}

/*
output
[Case 1] Empty BST -> contains(1001): false | inorder: []
[Notice] Ignored duplicate Claim ID: 1035

[Case 2] Populated Claim BST
  Lookup #1065 -> Present
  Lookup #9999 -> Absent
  Preorder  (Root -> L -> R) : [1050, 1020, 1010, 1035, 1080, 1065, 1095]
  Inorder   (L -> Root -> R) : [1010, 1020, 1035, 1050, 1065, 1080, 1095]
  Postorder (L -> R -> Root) : [1010, 1035, 1020, 1065, 1095, 1080, 1050]

Why Inorder is Sorted: Every left child is smaller than its parent and every right
child is larger, so visiting Left -> Root -> Right yields IDs in ascending order.

To manage insurance claim IDs with fast lookup and automatic duplicate rejection, I implemented a Binary Search Tree.
During insertion, smaller IDs branch left, larger IDs branch right, and repeated IDs are ignored without altering the tree.
Running an inorder traversal visits nodes in ascending numeric order, while preorder and postorder display the tree structure.
*/

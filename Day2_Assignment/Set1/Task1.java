import java.util.*;

public class Task1 {

    static class TreeNode {
        String label;
        TreeNode leftChild;
        TreeNode rightChild;

        TreeNode(String label) {
            this.label = label;
        }
    }

    static class CatalogTree {
        TreeNode rootNode;

        public void addCategory(String categoryName) {
            rootNode = insertNode(rootNode, categoryName);
        }

        private TreeNode insertNode(TreeNode node, String categoryName) {
            if (node == null) {
                return new TreeNode(categoryName);
            }
            int diff = categoryName.compareToIgnoreCase(node.label);
            if (diff < 0) {
                node.leftChild = insertNode(node.leftChild, categoryName);
            } else if (diff > 0) {
                node.rightChild = insertNode(node.rightChild, categoryName);
            }
            return node;
        }

        public boolean containsCategory(String target) {
            TreeNode ptr = rootNode;
            while (ptr != null) {
                int diff = target.compareToIgnoreCase(ptr.label);
                if (diff == 0) {
                    return true;
                }
                ptr = (diff < 0) ? ptr.leftChild : ptr.rightChild;
            }
            return false;
        }

        public void traverseInorder(TreeNode node, List<String> output) {
            if (node == null) return;
            traverseInorder(node.leftChild, output);
            output.add(node.label);
            traverseInorder(node.rightChild, output);
        }

        public void traversePreorder(TreeNode node, List<String> output) {
            if (node == null) return;
            output.add(node.label);
            traversePreorder(node.leftChild, output);
            traversePreorder(node.rightChild, output);
        }

        public void traversePostorder(TreeNode node, List<String> output) {
            if (node == null) return;
            traversePostorder(node.leftChild, output);
            traversePostorder(node.rightChild, output);
            output.add(node.label);
        }
    }

    public static void main(String[] args) {
        String[] storeCategories = {
            "Home", "Electronics", "Toys", "Books", "Furniture",
            "Sports", "Watches", "Apparel", "Cameras", "Garden",
            "Kitchen", "Beauty", "Footwear", "Gaming", "Grocery"
        };

        CatalogTree tree = new CatalogTree();
        for (String item : storeCategories) {
            tree.addCategory(item);
        }

        System.out.println("Total categories stored in BST: " + storeCategories.length);
        System.out.println("Check 'Cameras' -> " + (tree.containsCategory("Cameras") ? "Available" : "Missing"));
        System.out.println("Check 'Jewelry' -> " + (tree.containsCategory("Jewelry") ? "Available" : "Missing"));

        List<String> sortedOrder = new ArrayList<>();
        List<String> rootFirstOrder = new ArrayList<>();
        List<String> rootLastOrder = new ArrayList<>();

        tree.traverseInorder(tree.rootNode, sortedOrder);
        tree.traversePreorder(tree.rootNode, rootFirstOrder);
        tree.traversePostorder(tree.rootNode, rootLastOrder);

        System.out.println("\n-- Tree Traversals --");
        System.out.println("Inorder (Alphabetical) : " + sortedOrder);
        System.out.println("Preorder (Top-Down)    : " + rootFirstOrder);
        System.out.println("Postorder (Bottom-Up)  : " + rootLastOrder);
    }
}

/*
output
Total categories stored in BST: 15
Check 'Cameras' -> Available
Check 'Jewelry' -> Missing

-- Tree Traversals --
Inorder (Alphabetical) : [Apparel, Beauty, Books, Cameras, Electronics, Footwear, Furniture, Gaming, Garden, Grocery, Home, Kitchen, Sports, Toys, Watches]
Preorder (Top-Down)    : [Home, Electronics, Books, Apparel, Beauty, Cameras, Furniture, Footwear, Garden, Gaming, Grocery, Toys, Sports, Kitchen, Watches]
Postorder (Bottom-Up)  : [Beauty, Apparel, Cameras, Books, Footwear, Gaming, Grocery, Garden, Furniture, Electronics, Kitchen, Sports, Watches, Toys, Home]

To organize all 15 product categories for quick lookup and alphabetical display, I implemented a Binary Search Tree.
Each new category is compared lexicographically so smaller strings move to the left subtree and larger ones move right.
Using inorder traversal produces the sorted A-Z list, while preorder and postorder show the tree hierarchy in root-first and root-last order.
*/

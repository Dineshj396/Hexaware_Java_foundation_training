import java.util.*;

public class Task2 {

    static class HashNode {
        String itemSku;
        String itemDetails;
        HashNode nextNode;

        HashNode(String itemSku, String itemDetails) {
            this.itemSku = itemSku;
            this.itemDetails = itemDetails;
        }
    }

    static class LinkedHashTable {
        private final HashNode[] table;
        private final int tableSize;

        LinkedHashTable(int tableSize) {
            this.tableSize = tableSize;
            this.table = new HashNode[tableSize];
        }

        public int computeIndex(String key) {
            return Math.abs(key.hashCode()) % tableSize;
        }

        public void insert(String itemSku, String itemDetails) {
            int slot = computeIndex(itemSku);
            HashNode first = table[slot];
            HashNode cursor = first;
            while (cursor != null) {
                if (cursor.itemSku.equals(itemSku)) {
                    cursor.itemDetails = itemDetails;
                    return;
                }
                cursor = cursor.nextNode;
            }
            HashNode created = new HashNode(itemSku, itemDetails);
            created.nextNode = first;
            table[slot] = created;
        }

        public String find(String itemSku) {
            int slot = computeIndex(itemSku);
            HashNode cursor = table[slot];
            while (cursor != null) {
                if (cursor.itemSku.equals(itemSku)) {
                    return cursor.itemDetails;
                }
                cursor = cursor.nextNode;
            }
            return null;
        }

        public String formatSlotChain(int slot) {
            StringBuilder text = new StringBuilder();
            HashNode cursor = table[slot];
            while (cursor != null) {
                text.append("[").append(cursor.itemSku).append(" -> ").append(cursor.itemDetails).append("]");
                if (cursor.nextNode != null) {
                    text.append(" -> ");
                }
                cursor = cursor.nextNode;
            }
            return text.toString();
        }
    }

    public static void main(String[] args) {
        LinkedHashTable demoTable = new LinkedHashTable(8);
        String firstSku = "SKU-100";
        String secondSku = "SKU-108";
        for (int num = 101; num < 200; num++) {
            String probe = "SKU-" + num;
            if (demoTable.computeIndex(probe) == demoTable.computeIndex(firstSku)) {
                secondSku = probe;
                break;
            }
        }

        demoTable.insert(firstSku, "Wireless Mouse ($25)");
        demoTable.insert(secondSku, "USB-C Hub ($40)");
        int sharedSlot = demoTable.computeIndex(firstSku);

        System.out.println("[Part A] Hash Collision Test (Table Capacity = 8)");
        System.out.println("  Slot for " + firstSku + " : #" + demoTable.computeIndex(firstSku));
        System.out.println("  Slot for " + secondSku + " : #" + demoTable.computeIndex(secondSku));
        System.out.println("  Linked chain at slot #" + sharedSlot + " -> " + demoTable.formatSlotChain(sharedSlot));
        System.out.println("  Fetch " + firstSku + " -> " + demoTable.find(firstSku));
        System.out.println("  Fetch " + secondSku + " -> " + demoTable.find(secondSku));

        int itemCount = 100_000;
        LinkedHashTable myHashTable = new LinkedHashTable(131_072);
        Map<String, String> javaMap = new HashMap<>(131_072);

        String[] skuList = new String[itemCount];
        for (int i = 0; i < itemCount; i++) {
            skuList[i] = "SKU-" + (100000 + i);
            String desc = "Product #" + i;
            myHashTable.insert(skuList[i], desc);
            javaMap.put(skuList[i], desc);
        }

        Random rng = new Random(42);
        String[] lookupKeys = new String[itemCount];
        for (int i = 0; i < itemCount; i++) {
            lookupKeys[i] = skuList[rng.nextInt(itemCount)];
        }

        long startCustom = System.nanoTime();
        int customFound = 0;
        for (String key : lookupKeys) {
            if (myHashTable.find(key) != null) customFound++;
        }
        long customDuration = System.nanoTime() - startCustom;

        long startBuiltIn = System.nanoTime();
        int mapFound = 0;
        for (String key : lookupKeys) {
            if (javaMap.get(key) != null) mapFound++;
        }
        long builtInDuration = System.nanoTime() - startBuiltIn;

        System.out.println("\n[Part B] Benchmark: 100,000 Random SKU Lookups");
        System.out.printf("  Custom LinkedHashTable (%d hits) : %.4f ms%n", customFound, customDuration / 1_000_000.0);
        System.out.printf("  Java Standard HashMap  (%d hits) : %.4f ms%n", mapFound, builtInDuration / 1_000_000.0);
    }
}

/*
output
[Part A] Hash Collision Test (Table Capacity = 8)
  Slot for SKU-100 : #7
  Slot for SKU-108 : #7
  Linked chain at slot #7 -> [SKU-108 -> USB-C Hub ($40)] -> [SKU-100 -> Wireless Mouse ($25)]
  Fetch SKU-100 -> Wireless Mouse ($25)
  Fetch SKU-108 -> USB-C Hub ($40)

[Part B] Benchmark: 100,000 Random SKU Lookups
  Custom LinkedHashTable (100000 hits) : 47.2758 ms
  Java Standard HashMap  (100000 hits) : 35.3890 ms

For constant-time SKU retrieval, I created a hash table that resolves collisions using separate chaining with linked nodes.
If two SKUs map to the same array index, both entries stay linked in that bucket so neither overwrites the other.
Benchmarking 100,000 random lookups confirms that Java's standard HashMap outperforms the basic custom implementation.
*/

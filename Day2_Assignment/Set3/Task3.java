import java.util.*;

public class Task3 {

    static class CourierGraph {
        private final Map<String, List<String>> routes = new LinkedHashMap<>();

        public void registerHub(String hubName) {
            routes.putIfAbsent(hubName, new ArrayList<>());
        }

        public void connectHubs(String firstHub, String secondHub) {
            registerHub(firstHub);
            registerHub(secondHub);
            routes.get(firstHub).add(secondHub);
            routes.get(secondHub).add(firstHub);
        }

        public void displayNetwork() {
            System.out.println("-- Courier Hub Connections (10 Hubs) --");
            for (Map.Entry<String, List<String>> entry : routes.entrySet()) {
                System.out.println("  " + entry.getKey() + " : " + entry.getValue());
            }
        }

        public List<String> shortestHopPathBFS(String source, String target) {
            if (!routes.containsKey(source) || !routes.containsKey(target)) {
                return Collections.emptyList();
            }
            Queue<String> queue = new LinkedList<>();
            Map<String, String> parentHub = new HashMap<>();
            Set<String> visited = new HashSet<>();

            queue.offer(source);
            visited.add(source);
            parentHub.put(source, null);

            while (!queue.isEmpty()) {
                String current = queue.poll();
                if (current.equals(target)) {
                    List<String> path = new ArrayList<>();
                    for (String cursor = target; cursor != null; cursor = parentHub.get(cursor)) {
                        path.add(cursor);
                    }
                    Collections.reverse(path);
                    return path;
                }
                for (String adjacent : routes.get(current)) {
                    if (!visited.contains(adjacent)) {
                        visited.add(adjacent);
                        parentHub.put(adjacent, current);
                        queue.offer(adjacent);
                    }
                }
            }
            return Collections.emptyList();
        }

        public List<String> exploreReachableDFS(String startHub) {
            List<String> reached = new ArrayList<>();
            if (!routes.containsKey(startHub)) return reached;
            Set<String> visited = new HashSet<>();
            traverseDFS(startHub, visited, reached);
            return reached;
        }

        private void traverseDFS(String currentHub, Set<String> visited, List<String> reached) {
            visited.add(currentHub);
            reached.add(currentHub);
            for (String adjacent : routes.get(currentHub)) {
                if (!visited.contains(adjacent)) {
                    traverseDFS(adjacent, visited, reached);
                }
            }
        }
    }

    public static void main(String[] args) {
        CourierGraph network = new CourierGraph();

        network.connectHubs("DEL", "JAI");
        network.connectHubs("DEL", "CCU");
        network.connectHubs("DEL", "HYD");
        network.connectHubs("JAI", "AMD");
        network.connectHubs("AMD", "BOM");
        network.connectHubs("BOM", "PNQ");
        network.connectHubs("BOM", "HYD");
        network.connectHubs("PNQ", "BLR");
        network.connectHubs("HYD", "BLR");
        network.connectHubs("HYD", "MAA");
        network.connectHubs("HYD", "CCU");
        network.connectHubs("BLR", "COK");
        network.connectHubs("MAA", "COK");

        network.displayNetwork();

        List<String> bestRoute = network.shortestHopPathBFS("AMD", "COK");
        System.out.println("\nShortest path AMD -> COK (BFS): " + bestRoute
                + " [" + (bestRoute.size() - 1) + " hops]");

        List<String> connectedHubs = network.exploreReachableDFS("HYD");
        System.out.println("Reachable hubs from HYD (DFS, total "
                + connectedHubs.size() + "): " + connectedHubs);
    }
}

/*
output
-- Courier Hub Connections (10 Hubs) --
  DEL : [JAI, CCU, HYD]
  JAI : [DEL, AMD]
  CCU : [DEL, HYD]
  HYD : [DEL, BOM, BLR, MAA, CCU]
  AMD : [JAI, BOM]
  BOM : [AMD, PNQ, HYD]
  PNQ : [BOM, BLR]
  BLR : [PNQ, HYD, COK]
  MAA : [HYD, COK]
  COK : [BLR, MAA]

Shortest path AMD -> COK (BFS): [AMD, BOM, PNQ, BLR, COK] [4 hops]
Reachable hubs from HYD (DFS, total 10): [HYD, DEL, JAI, AMD, BOM, PNQ, BLR, COK, MAA, CCU]

I modeled the 10 regional courier hubs and their bidirectional links as an undirected graph backed by an adjacency list.
Using Breadth-First Search guarantees finding the path with the minimum number of hops between any two hubs (such as AMD to COK).
Using Depth-First Search starting from the HYD hub traverses all connected edges to verify every hub reachable from the central depot.
*/

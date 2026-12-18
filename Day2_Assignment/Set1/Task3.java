import java.util.*;

public class Task3 {

    static class DependencyNetwork {
        private final Map<String, List<String>> graph = new LinkedHashMap<>();

        public void registerService(String name) {
            graph.putIfAbsent(name, new ArrayList<>());
        }

        public void addEdge(String requiredService, String targetService) {
            registerService(requiredService);
            registerService(targetService);
            graph.get(requiredService).add(targetService);
        }

        public List<String> computeDeploySequenceBFS() {
            Map<String, Integer> incomingCount = new LinkedHashMap<>();
            for (String svc : graph.keySet()) {
                incomingCount.put(svc, 0);
            }
            for (String src : graph.keySet()) {
                for (String dst : graph.get(src)) {
                    incomingCount.put(dst, incomingCount.get(dst) + 1);
                }
            }

            Queue<String> readyQueue = new LinkedList<>();
            for (Map.Entry<String, Integer> pair : incomingCount.entrySet()) {
                if (pair.getValue() == 0) {
                    readyQueue.offer(pair.getKey());
                }
            }

            List<String> sequence = new ArrayList<>();
            while (!readyQueue.isEmpty()) {
                String active = readyQueue.poll();
                sequence.add(active);
                for (String neighbor : graph.get(active)) {
                    int remaining = incomingCount.get(neighbor) - 1;
                    incomingCount.put(neighbor, remaining);
                    if (remaining == 0) {
                        readyQueue.offer(neighbor);
                    }
                }
            }

            if (sequence.size() != graph.size()) {
                return Collections.emptyList();
            }
            return sequence;
        }

        public boolean containsCycleDFS() {
            Map<String, Integer> visitMark = new HashMap<>();
            for (String svc : graph.keySet()) {
                visitMark.put(svc, 0);
            }
            for (String svc : graph.keySet()) {
                if (visitMark.get(svc) == 0 && checkCycle(svc, visitMark)) {
                    return true;
                }
            }
            return false;
        }

        private boolean checkCycle(String current, Map<String, Integer> visitMark) {
            visitMark.put(current, 1);
            for (String neighbor : graph.get(current)) {
                int mark = visitMark.get(neighbor);
                if (mark == 1) {
                    return true;
                }
                if (mark == 0 && checkCycle(neighbor, visitMark)) {
                    return true;
                }
            }
            visitMark.put(current, 2);
            return false;
        }
    }

    public static void main(String[] args) {
        DependencyNetwork cleanNetwork = new DependencyNetwork();
        cleanNetwork.addEdge("database", "inventory");
        cleanNetwork.addEdge("auth", "cart");
        cleanNetwork.addEdge("inventory", "pricing");
        cleanNetwork.addEdge("pricing", "cart");
        cleanNetwork.addEdge("cart", "checkout");
        cleanNetwork.addEdge("payment", "checkout");
        cleanNetwork.addEdge("checkout", "notification");

        System.out.println("[Scenario 1] Acyclic Microservice Graph");
        System.out.println("  Has cycle (DFS)?        -> " + (cleanNetwork.containsCycleDFS() ? "Yes" : "No"));
        System.out.println("  Startup sequence (BFS)  -> " + cleanNetwork.computeDeploySequenceBFS());

        DependencyNetwork brokenNetwork = new DependencyNetwork();
        brokenNetwork.addEdge("inventory", "pricing");
        brokenNetwork.addEdge("pricing", "promo");
        brokenNetwork.addEdge("promo", "cart");
        brokenNetwork.addEdge("cart", "pricing");

        System.out.println("\n[Scenario 2] Microservice Graph With Cycle");
        System.out.println("  Has cycle (DFS)?        -> " + (brokenNetwork.containsCycleDFS() ? "Yes" : "No"));
        List<String> deployPlan = brokenNetwork.computeDeploySequenceBFS();
        System.out.println("  Startup sequence (BFS)  -> "
                + (deployPlan.isEmpty() ? "Cannot deploy: circular dependency found" : deployPlan));
    }
}

/*
output
[Scenario 1] Acyclic Microservice Graph
  Has cycle (DFS)?        -> No
  Startup sequence (BFS)  -> [database, auth, payment, inventory, pricing, cart, checkout, notification]

[Scenario 2] Microservice Graph With Cycle
  Has cycle (DFS)?        -> Yes
  Startup sequence (BFS)  -> Cannot deploy: circular dependency found

Because microservices rely on other services starting up first, I represented them as a directed dependency graph.
Kahn's BFS topological sort processes services with zero unmet prerequisites to produce a safe rollout sequence.
Meanwhile, a three-state DFS traversal catches any cycle in the graph that would make a valid startup order impossible.
*/

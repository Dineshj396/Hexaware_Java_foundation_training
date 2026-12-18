import java.util.*;

public class Task3 {

    static class ClaimPipelineGraph {
        private final Map<String, List<String>> transitions = new LinkedHashMap<>();

        public void registerStage(String stageName) {
            transitions.putIfAbsent(stageName, new ArrayList<>());
        }

        public void connectStages(String sourceStage, String nextStage) {
            registerStage(sourceStage);
            registerStage(nextStage);
            transitions.get(sourceStage).add(nextStage);
        }

        public List<String> findFewestStepsBFS(String origin, String destination) {
            if (!transitions.containsKey(origin) || !transitions.containsKey(destination)) {
                return Collections.emptyList();
            }

            Queue<String> frontier = new LinkedList<>();
            Map<String, String> previousStage = new HashMap<>();
            Set<String> seen = new HashSet<>();

            frontier.offer(origin);
            seen.add(origin);
            previousStage.put(origin, null);

            while (!frontier.isEmpty()) {
                String active = frontier.poll();
                if (active.equals(destination)) {
                    List<String> route = new ArrayList<>();
                    for (String step = destination; step != null; step = previousStage.get(step)) {
                        route.add(step);
                    }
                    Collections.reverse(route);
                    return route;
                }
                for (String neighbor : transitions.get(active)) {
                    if (!seen.contains(neighbor)) {
                        seen.add(neighbor);
                        previousStage.put(neighbor, active);
                        frontier.offer(neighbor);
                    }
                }
            }
            return Collections.emptyList();
        }

        public boolean detectCycleDFS() {
            Map<String, Integer> visitStatus = new HashMap<>();
            for (String stage : transitions.keySet()) {
                visitStatus.put(stage, 0);
            }

            for (String stage : transitions.keySet()) {
                if (visitStatus.get(stage) == 0 && exploreCycle(stage, visitStatus)) {
                    return true;
                }
            }
            return false;
        }

        private boolean exploreCycle(String stage, Map<String, Integer> visitStatus) {
            visitStatus.put(stage, 1);
            for (String neighbor : transitions.get(stage)) {
                int status = visitStatus.get(neighbor);
                if (status == 1) return true;
                if (status == 0 && exploreCycle(neighbor, visitStatus)) return true;
            }
            visitStatus.put(stage, 2);
            return false;
        }
    }

    public static void main(String[] args) {
        ClaimPipelineGraph emptyPipeline = new ClaimPipelineGraph();
        System.out.println("[Case 1] Empty Workflow -> route: " + emptyPipeline.findFewestStepsBFS("Registration", "Settlement")
                + " | cycle: " + emptyPipeline.detectCycleDFS());

        ClaimPipelineGraph validPipeline = new ClaimPipelineGraph();
        validPipeline.connectStages("Registration", "Assessment");
        validPipeline.connectStages("Registration", "FastTrackApproval");
        validPipeline.connectStages("FastTrackApproval", "Settlement");
        validPipeline.connectStages("Assessment", "Surveyor");
        validPipeline.connectStages("Surveyor", "Settlement");

        System.out.println("\n[Case 2] Standard Approval Pipeline");
        System.out.println("  Min-stage path (Registration -> Settlement, BFS) : "
                + validPipeline.findFewestStepsBFS("Registration", "Settlement"));
        System.out.println("  Reverse check  (Settlement -> Registration, BFS) : "
                + validPipeline.findFewestStepsBFS("Settlement", "Registration"));
        System.out.println("  Cycle present (DFS)? " + (validPipeline.detectCycleDFS() ? "Yes" : "No"));

        ClaimPipelineGraph loopedPipeline = new ClaimPipelineGraph();
        loopedPipeline.connectStages("Registration", "Assessment");
        loopedPipeline.connectStages("Assessment", "Surveyor");
        loopedPipeline.connectStages("Surveyor", "Assessment");
        loopedPipeline.connectStages("Surveyor", "Settlement");

        System.out.println("\n[Case 3] Cyclic Approval Pipeline");
        System.out.println("  Cycle present (DFS)? " + (loopedPipeline.detectCycleDFS() ? "Yes" : "No"));
    }
}

/*
output
[Case 1] Empty Workflow -> route: [] | cycle: false

[Case 2] Standard Approval Pipeline
  Min-stage path (Registration -> Settlement, BFS) : [Registration, FastTrackApproval, Settlement]
  Reverse check  (Settlement -> Registration, BFS) : []
  Cycle present (DFS)? No

[Case 3] Cyclic Approval Pipeline
  Cycle present (DFS)? Yes

The claim lifecycle flows through ordered processing stages, which maps cleanly to a directed graph.
Breadth-First Search explores the workflow level by level to uncover the shortest path in terms of stage count from Registration to Settlement.
Depth-First Search tracks active recursion states to spot any back-edge cycle where a stage loops back to an earlier step.
*/

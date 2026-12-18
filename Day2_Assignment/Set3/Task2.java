import java.util.*;

public class Task2 {

    static class ShipmentRecord {
        String trackingCode;
        String latestHub;
        String deliveryState;
        List<String> checkpointLog = new ArrayList<>();

        ShipmentRecord(String trackingCode) {
            this.trackingCode = trackingCode;
        }
    }

    static class ParcelTracker {
        private final Map<String, ShipmentRecord> shipments = new HashMap<>();
        private final Map<String, Set<String>> hubVisitSets = new HashMap<>();

        public void logCheckpoint(String trackingCode, String hub, String deliveryState) {
            shipments.putIfAbsent(trackingCode, new ShipmentRecord(trackingCode));
            hubVisitSets.putIfAbsent(trackingCode, new HashSet<>());

            ShipmentRecord record = shipments.get(trackingCode);
            Set<String> seenHubs = hubVisitSets.get(trackingCode);

            if (!seenHubs.add(hub)) {
                System.out.println("[DUPLICATE SCAN] " + trackingCode + " was already logged at hub " + hub);
            } else {
                record.latestHub = hub;
                record.deliveryState = deliveryState;
                record.checkpointLog.add(hub + " (" + deliveryState + ")");
            }
        }

        public ShipmentRecord findParcel(String trackingCode) {
            return shipments.get(trackingCode);
        }
    }

    public static void main(String[] args) {
        ParcelTracker tracker = new ParcelTracker();

        tracker.logCheckpoint("TRK-5001", "DEL", "Dispatched");
        tracker.logCheckpoint("TRK-5002", "BOM", "In Transit");
        tracker.logCheckpoint("TRK-5001", "HYD", "Arrived at Hub");
        tracker.logCheckpoint("TRK-5001", "HYD", "Arrived at Hub");
        tracker.logCheckpoint("TRK-5002", "BLR", "Out for Delivery");
        tracker.logCheckpoint("TRK-5002", "BOM", "Re-scanned");
        tracker.logCheckpoint("TRK-5001", "MAA", "Delivered");

        System.out.println("\n-- Shipment Status Lookup --");
        for (String code : new String[]{"TRK-5001", "TRK-5002", "TRK-9999"}) {
            ShipmentRecord found = tracker.findParcel(code);
            if (found == null) {
                System.out.println("  " + code + " : No record found");
            } else {
                System.out.println("  " + code + " : Hub=" + found.latestHub
                        + " | State=" + found.deliveryState + " | Route=" + found.checkpointLog);
            }
        }
    }
}

/*
output
[DUPLICATE SCAN] TRK-5001 was already logged at hub HYD
[DUPLICATE SCAN] TRK-5002 was already logged at hub BOM

-- Shipment Status Lookup --
  TRK-5001 : Hub=MAA | State=Delivered | Route=[DEL (Dispatched), HYD (Arrived at Hub), MAA (Delivered)]
  TRK-5002 : Hub=BLR | State=Out for Delivery | Route=[BOM (In Transit), BLR (Out for Delivery)]
  TRK-9999 : No record found

For fast O(1) parcel status lookup by tracking code, I stored each shipment's details inside a HashMap.
Alongside it, a second HashMap maps every tracking code to a HashSet containing the hubs where that parcel has already been scanned.
Whenever HashSet.add() returns false for a hub, the system immediately catches the duplicate checkpoint and raises an alert without corrupting the scan history.
*/

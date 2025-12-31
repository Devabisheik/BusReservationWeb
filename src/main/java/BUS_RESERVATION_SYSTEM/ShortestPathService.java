package BUS_RESERVATION_SYSTEM;

import com.google.ortools.Loader;
import com.google.ortools.graph.MinCostFlow;
import com.google.ortools.graph.MinCostFlowBase;

import java.util.*;

public class ShortestPathService {

    /* ===================== ROAD MODEL ===================== */
    static class Road {
        int from;
        int to;
        int distance;

        Road(int from, int to, int distance) {
            this.from = from;
            this.to = to;
            this.distance = distance;
        }
    }

    /* ===================== DISTRICT MAP ===================== */
    static class DistrictMap {

        private static final String[] DISTRICTS = {
                "Ariyalur", "Chengalpattu", "Chennai", "Coimbatore", "Cuddalore",
                "Dharmapuri", "Dindigul", "Erode", "Kallakurichi", "Kanchipuram",
                "Kanyakumari", "Karur", "Krishnagiri", "Madurai", "Mayiladuthurai",
                "Nagapattinam", "Namakkal", "Nilgiris", "Perambalur", "Pudukkottai",
                "Ramanathapuram", "Ranipet", "Salem", "Sivagangai", "Tenkasi",
                "Thanjavur", "Theni", "Thoothukudi", "Tiruchirappalli",
                "Tirunelveli", "Tirupattur", "Tiruppur", "Tiruvallur",
                "Tiruvannamalai", "Tiruvarur", "Vellore", "Viluppuram",
                "Virudhunagar"
        };

        private static final Map<String, Integer> nameToId = new HashMap<>();
        private static final Map<Integer, String> idToName = new HashMap<>();

        static {
            for (int i = 0; i < DISTRICTS.length; i++) {
                nameToId.put(DISTRICTS[i].toLowerCase(), i);
                idToName.put(i, DISTRICTS[i]);
            }
        }

        static int getId(String name) {
            return nameToId.get(name.toLowerCase());
        }

        static String getName(int id) {
            return idToName.get(id);
        }
    }

    /* ===================== RESULT ===================== */
    static class Result {
        List<String> path;
        long distance;

        Result(List<String> path, long distance) {
            this.path = path;
            this.distance = distance;
        }
    }

    /* ===================== ROADS ===================== */
    static List<Road> roads = List.of(
            new Road(3, 31, 55),
            new Road(31, 7, 55),
            new Road(7, 22, 64),
            new Road(22, 8, 91),
            new Road(8, 36, 45),
            new Road(2, 1, 55),
            new Road(1, 36, 105),
            new Road(36, 22, 140),
            new Road(2, 21, 87),
            new Road(21, 35, 28),
            new Road(35, 12, 90),
            new Road(12, 22, 90),
            new Road(22, 16, 52),
            new Road(16, 11, 45),
            new Road(11, 28, 83),
            new Road(28, 25, 56),
            new Road(28, 13, 135),
            new Road(13, 37, 54),
            new Road(37, 29, 110),
            new Road(29, 10, 85),
            new Road(13, 23, 45),
            new Road(23, 20, 95),
            new Road(20, 27, 90),
            new Road(6, 13, 63),
            new Road(6, 26, 75),
            new Road(3, 17, 90),
            new Road(22, 5, 70),
            new Road(36, 18, 60),
            new Road(18, 0, 30),
            new Road(18, 28, 58),
            new Road(22, 28, 135),
            new Road(25, 15, 75),
            new Road(4, 18, 95),
            new Road(12, 30, 65),
            new Road(19, 28, 55),
            new Road(19, 25, 65),
            new Road(19, 23, 85),
            new Road(19, 20, 120)
    );

    /* ===================== BLOCKED ROADS ===================== */
    static Set<String> blockedRoads = new HashSet<>();

    static void blockRoad(String fromDistrict, String toDistrict) {
        int from = DistrictMap.getId(fromDistrict);
        int to = DistrictMap.getId(toDistrict);
        blockedRoads.add(from + "-" + to);
        blockedRoads.add(to + "-" + from);
    }

    /* ===================== SHORTEST PATH ===================== */
    public static Result findRoute(int src, int dest) {

        MinCostFlow flow = new MinCostFlow();

        for (Road r : roads) {

            String f = r.from + "-" + r.to;
            String b = r.to + "-" + r.from;

            if (blockedRoads.contains(f) || blockedRoads.contains(b)) {
                continue;
            }

            flow.addArcWithCapacityAndUnitCost(r.from, r.to, 1, r.distance);
            flow.addArcWithCapacityAndUnitCost(r.to, r.from, 1, r.distance);
        }

        flow.setNodeSupply(src, 1);
        flow.setNodeSupply(dest, -1);

        if (flow.solve() != MinCostFlowBase.Status.OPTIMAL) {
            return null;
        }

        long totalDistance = flow.getOptimalCost();

        Map<Integer, Integer> parent = new HashMap<>();
        for (int i = 0; i < flow.getNumArcs(); i++) {
            if (flow.getFlow(i) > 0) {
                parent.put(flow.getTail(i), flow.getHead(i));
            }
        }

        List<String> path = new ArrayList<>();
        int current = src;
        path.add(DistrictMap.getName(current));

        while (current != dest) {
            current = parent.get(current);
            path.add(DistrictMap.getName(current));
        }

        return new Result(path, totalDistance);
    }

    /* ===================== API METHOD ===================== */
    public static int calculateCost(String userSource, String userDestination) {

        Loader.loadNativeLibraries();

        // Example block
         blockRoad("Chennai", "Perambalur");
         displayRoute(userSource, userDestination);
        int source = DistrictMap.getId(userSource);
        int destination = DistrictMap.getId(userDestination);

        Result result = findRoute(source, destination);

        if (result == null) {
            return -1;
            
        }

        return (int) (result.distance * 2);
    }
    public static Map<String,String> displayRoute(String userSource, String userDestination) {

        Loader.loadNativeLibraries();

        int source = DistrictMap.getId(userSource);
        int destination = DistrictMap.getId(userDestination);

        
        Result result = findRoute(source, destination);

        if (result == null) {
            System.out.println("No route found");
            return null;
        }

//        System.out.println("Route:");
//        System.out.println(String.join(" -> ", result.path));
//        System.out.println("Distance: " + result.distance + " km");
        Map<String,String> map= new HashMap<>();
        map.put("route", String.join(" -> ", result.path));
        map.put("distance", result.distance + "km");
        return map;
    }

}

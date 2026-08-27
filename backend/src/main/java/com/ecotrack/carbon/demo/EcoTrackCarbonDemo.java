package com.ecotrack.carbon.demo;

import com.ecotrack.carbon.model.Device;
import com.ecotrack.carbon.model.Laptop;
import com.ecotrack.carbon.model.Server;
import com.ecotrack.carbon.service.CarbonAggregationService;

import java.util.Arrays;
import java.util.List;
import java.util.Map;

public class EcoTrackCarbonDemo {

    public static void main(String[] args) {
        List<Device> devices = Arrays.asList(
                new Server("SRV-001", "Serveur principal", 8760, 420, 0.00031, 0.72),
                new Server("SRV-002", "Serveur backup", 7000, 310, 0.00031, 0.58),
                new Laptop("LAP-101", "Laptop RH", 1800, 65, 0.00019, 14.0),
                new Laptop("LAP-102", "Laptop Data", 2000, 72, 0.00019, 15.6),
                new Laptop("LAP-103", "Laptop manager", 1600, 60, 0.00019, 13.3)
        );

        CarbonAggregationService aggregator = new CarbonAggregationService();

        double totalCo2eKg = aggregator.totalCo2eKg(devices);
        double averageCo2eKg = aggregator.averageCo2eKg(devices);
        Map<String, Double> grouped = aggregator.groupByTypeAndSum(devices);
        List<Map.Entry<String, Double>> topEmitters = aggregator.topEmitters(devices, 3);

        System.out.println("=== EcoTrack - Carbon footprint summary ===");
        System.out.println("Total CO2e kg : " + String.format("%.2f", totalCo2eKg));
        System.out.println("Average CO2e kg per asset : " + String.format("%.2f", averageCo2eKg));

        System.out.println("\n--- Aggregation by type (LINQ equivalent via Stream API) ---");
        grouped.forEach((type, value) ->
                System.out.println(type + " => " + String.format("%.2f", value) + " kg CO2e"));

        System.out.println("\n--- Top emitters ---");
        topEmitters.forEach(entry ->
                System.out.println(entry.getKey() + " => " + String.format("%.2f", entry.getValue()) + " kg CO2e"));
    }
}

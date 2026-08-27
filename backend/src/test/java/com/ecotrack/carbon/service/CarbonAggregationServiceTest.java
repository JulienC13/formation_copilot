package com.ecotrack.carbon.service;

import com.ecotrack.carbon.model.Device;
import com.ecotrack.carbon.model.Laptop;
import com.ecotrack.carbon.model.Server;
import org.junit.Assert;
import org.junit.Test;

import java.util.Arrays;
import java.util.List;
import java.util.Map;

public class CarbonAggregationServiceTest {

    @Test
    public void shouldSumAllCo2eValues() {
        List<Device> devices = Arrays.asList(
                new Server("SRV-01", "Serveur A", 8760, 420, 0.00031, 0.7),
                new Laptop("LAP-01", "Laptop A", 1800, 65, 0.00019, 14.0),
                new Laptop("LAP-02", "Laptop B", 2000, 72, 0.00019, 15.6)
        );

        CarbonAggregationService service = new CarbonAggregationService();
        double total = service.totalCo2eKg(devices);

        Assert.assertTrue(total > 0.0);
        Assert.assertEquals(1.47331188, total, 0.000001);
    }

    @Test
    public void shouldCalculateAverageCo2e() {
        List<Device> devices = Arrays.asList(
                new Server("SRV-01", "Serveur A", 8760, 420, 0.00031, 0.7),
                new Laptop("LAP-01", "Laptop A", 1800, 65, 0.00019, 14.0)
        );

        CarbonAggregationService service = new CarbonAggregationService();
        double average = service.averageCo2eKg(devices);

        Assert.assertEquals(0.72155322, average, 0.000001);
    }

    @Test
    public void shouldHandleEmptyAndNullCollectionsSafely() {
        CarbonAggregationService service = new CarbonAggregationService();

        Assert.assertEquals(0.0, service.totalCo2eKg(null), 0.0);
        Assert.assertEquals(0.0, service.averageCo2eKg(null), 0.0);
        Assert.assertTrue(service.groupByTypeAndSum(null).isEmpty());
        Assert.assertTrue(service.topEmitters(null, 5).isEmpty());

        List<Device> emptyDevices = Arrays.asList();
        Assert.assertEquals(0.0, service.totalCo2eKg(emptyDevices), 0.0);
        Assert.assertEquals(0.0, service.averageCo2eKg(emptyDevices), 0.0);
        Assert.assertTrue(service.groupByTypeAndSum(emptyDevices).isEmpty());
    }

    @Test
    public void shouldIgnoreNullItemsDuringAggregation() {
        CarbonAggregationService service = new CarbonAggregationService();
        List<Device> devices = Arrays.asList(
                new Server("SRV-01", "Serveur A", 8760, 420, 0.00031, 0.7),
                null,
                new Laptop("LAP-01", "Laptop A", 1800, 65, 0.00019, 14.0)
        );

        double total = service.totalCo2eKg(devices);
        Assert.assertEquals(1.44310644, total, 0.000001);
    }

    @Test
    public void shouldGroupByTypeAndSum() {
        List<Device> devices = Arrays.asList(
                new Server("SRV-01", "Serveur A", 8760, 420, 0.00031, 0.7),
                new Server("SRV-02", "Serveur B", 7000, 310, 0.00031, 0.6),
                new Laptop("LAP-01", "Laptop A", 1800, 65, 0.00019, 14.0)
        );

        CarbonAggregationService service = new CarbonAggregationService();
        Map<String, Double> result = service.groupByTypeAndSum(devices);

        Assert.assertTrue(result.containsKey("Server"));
        Assert.assertTrue(result.containsKey("Laptop"));
        Assert.assertTrue(result.get("Server") > result.get("Laptop"));
    }

    @Test
    public void shouldReturnTopEmittersSortedByDescendingValue() {
        List<Device> devices = Arrays.asList(
                new Server("SRV-01", "Serveur A", 8760, 420, 0.00031, 0.9),
                new Laptop("LAP-01", "Laptop A", 1800, 65, 0.00019, 14.0),
                new Server("SRV-02", "Serveur B", 7000, 310, 0.00031, 0.5)
        );

        CarbonAggregationService service = new CarbonAggregationService();
        List<Map.Entry<String, Double>> top = service.topEmitters(devices, 2);

        Assert.assertEquals(2, top.size());
        Assert.assertEquals("Server", top.get(0).getKey());
    }
}

package com.ecotrack.carbon.model;

import org.junit.Assert;
import org.junit.Test;

public class ServerTest {

    @Test
    public void shouldCalculateServerCo2eWithCpuLoad() {
        Server server = new Server("SRV-01", "Serveur test", 8760, 420, 0.00031, 0.72);

        double result = server.calculateCo2eKg();

        Assert.assertTrue(result > 0.0);
        Assert.assertEquals(1.427971104, result, 0.000001);
    }

    @Test
    public void shouldIncreaseCo2eWhenCpuLoadIsHigher() {
        Server lowLoadServer = new Server("SRV-01", "Low load", 8760, 420, 0.00031, 0.20);
        Server highLoadServer = new Server("SRV-02", "High load", 8760, 420, 0.00031, 0.90);

        double lowResult = lowLoadServer.calculateCo2eKg();
        double highResult = highLoadServer.calculateCo2eKg();

        Assert.assertTrue(highResult > lowResult);
    }

    @Test
    public void shouldRejectInvalidCpuLoadRatio() {
        Assert.assertThrows(IllegalArgumentException.class, () ->
                new Server("SRV-03", "Invalid cpu", 8760, 420, 0.00031, -0.1));

        Assert.assertThrows(IllegalArgumentException.class, () ->
                new Server("SRV-04", "Invalid cpu", 8760, 420, 0.00031, 1.5));
    }
}

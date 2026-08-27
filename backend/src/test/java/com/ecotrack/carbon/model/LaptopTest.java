package com.ecotrack.carbon.model;

import org.junit.Assert;
import org.junit.Test;

public class LaptopTest {

    @Test
    public void shouldCalculateLaptopCo2eWithScreenAdjustment() {
        Laptop laptop = new Laptop("LAP-01", "Laptop test", 1800, 65, 0.00019, 14.0);

        double result = laptop.calculateCo2eKg();

        Assert.assertTrue(result > 0.0);
        Assert.assertEquals(0.0231192, result, 0.000001);
    }

    @Test
    public void shouldIncreaseCo2eForLargerScreen() {
        Laptop standardLaptop = new Laptop("LAP-01", "Laptop standard", 1800, 65, 0.00019, 13.0);
        Laptop largeLaptop = new Laptop("LAP-02", "Laptop large", 1800, 65, 0.00019, 17.0);

        double standardResult = standardLaptop.calculateCo2eKg();
        double largeResult = largeLaptop.calculateCo2eKg();

        Assert.assertTrue(largeResult > standardResult);
    }

    @Test
    public void shouldRejectInvalidLaptopParameters() {
        Assert.assertThrows(IllegalArgumentException.class, () ->
                new Laptop(null, "Laptop invalid", 1800, 65, 0.00019, 14.0));

        Assert.assertThrows(IllegalArgumentException.class, () ->
                new Laptop("LAP-03", "Laptop invalid", 1800, 0, 0.00019, 14.0));

        Assert.assertThrows(IllegalArgumentException.class, () ->
                new Laptop("LAP-04", "Laptop invalid", 1800, 65, 0.00019, 0.0));
    }
}

package com.ecotrack.carbon.model;

public class Laptop extends Device {
    private final double screenSizeInches;

    public Laptop(String id, String name, double annualUsageHours, double powerWatts, double emissionFactorKgPerKwh, double screenSizeInches) {
        super(id, name, annualUsageHours, powerWatts, emissionFactorKgPerKwh);
        if (Double.isNaN(screenSizeInches) || Double.isInfinite(screenSizeInches) || screenSizeInches <= 0.0) {
            throw new IllegalArgumentException("screenSizeInches must be a positive finite number");
        }
        this.screenSizeInches = screenSizeInches;
    }

    public double getScreenSizeInches() {
        return screenSizeInches;
    }

    @Override
    public double calculateCo2eKg() {
        double baseCo2e = super.calculateCo2eKg();
        double screenAdjustment = 1.0 + ((screenSizeInches - 13.0) * 0.04);
        return baseCo2e * screenAdjustment;
    }
}

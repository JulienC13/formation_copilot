package com.ecotrack.carbon.model;

import com.ecotrack.carbon.service.CarbonCalculable;

public abstract class Device implements CarbonCalculable {
    private final String id;
    private final String name;
    private final double annualUsageHours;
    private final double powerWatts;
    private final double emissionFactorKgPerKwh;

    protected Device(String id, String name, double annualUsageHours, double powerWatts, double emissionFactorKgPerKwh) {
        this.id = validateRequiredText("id", id);
        this.name = validateRequiredText("name", name);
        this.annualUsageHours = validatePositiveNumber("annualUsageHours", annualUsageHours);
        this.powerWatts = validatePositiveNumber("powerWatts", powerWatts);
        this.emissionFactorKgPerKwh = validatePositiveNumber("emissionFactorKgPerKwh", emissionFactorKgPerKwh);
    }

    private static String validateRequiredText(String fieldName, String value) {
        if (value == null || value.trim().isEmpty()) {
            throw new IllegalArgumentException(fieldName + " must not be null or blank");
        }
        return value.trim();
    }

    private static double validatePositiveNumber(String fieldName, double value) {
        if (Double.isNaN(value) || Double.isInfinite(value) || value <= 0.0) {
            throw new IllegalArgumentException(fieldName + " must be a positive finite number");
        }
        return value;
    }

    public String getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public double getAnnualUsageHours() {
        return annualUsageHours;
    }

    public double getPowerWatts() {
        return powerWatts;
    }

    public double getEmissionFactorKgPerKwh() {
        return emissionFactorKgPerKwh;
    }

    protected double computeAnnualKwh() {
        return (powerWatts * annualUsageHours) / 1000.0;
    }

    @Override
    public double calculateCo2eKg() {
        return computeAnnualKwh() * emissionFactorKgPerKwh;
    }
}

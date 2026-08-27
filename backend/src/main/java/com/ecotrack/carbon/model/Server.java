package com.ecotrack.carbon.model;

public class Server extends Device {
    private final double cpuLoadRatio;

    public Server(String id, String name, double annualUsageHours, double powerWatts, double emissionFactorKgPerKwh, double cpuLoadRatio) {
        super(id, name, annualUsageHours, powerWatts, emissionFactorKgPerKwh);
        if (Double.isNaN(cpuLoadRatio) || Double.isInfinite(cpuLoadRatio) || cpuLoadRatio < 0.0 || cpuLoadRatio > 1.0) {
            throw new IllegalArgumentException("cpuLoadRatio must be a finite value between 0.0 and 1.0");
        }
        this.cpuLoadRatio = cpuLoadRatio;
    }

    public double getCpuLoadRatio() {
        return cpuLoadRatio;
    }

    @Override
    public double calculateCo2eKg() {
        double baseCo2e = super.calculateCo2eKg();
        double loadAdjustment = 1.0 + (cpuLoadRatio * 0.35);
        return baseCo2e * loadAdjustment;
    }
}

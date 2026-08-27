package com.ecotrack.carbon.service;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

public class CarbonAggregationService {

    public double totalCo2eKg(List<? extends CarbonCalculable> items) {
        if (items == null || items.isEmpty()) {
            return 0.0;
        }
        return items.stream()
                .filter(Objects::nonNull)
                .mapToDouble(CarbonCalculable::calculateCo2eKg)
                .sum();
    }

    public double averageCo2eKg(List<? extends CarbonCalculable> items) {
        if (items == null || items.isEmpty()) {
            return 0.0;
        }

        List<? extends CarbonCalculable> validItems = items.stream()
                .filter(Objects::nonNull)
                .collect(Collectors.toList());

        if (validItems.isEmpty()) {
            return 0.0;
        }

        return validItems.stream()
                .mapToDouble(CarbonCalculable::calculateCo2eKg)
                .average()
                .orElse(0.0);
    }

    public Map<String, Double> groupByTypeAndSum(List<? extends CarbonCalculable> items) {
        if (items == null || items.isEmpty()) {
            return Collections.emptyMap();
        }

        return items.stream()
                .filter(Objects::nonNull)
                .collect(Collectors.groupingBy(
                        item -> item.getClass().getSimpleName(),
                        Collectors.summingDouble(CarbonCalculable::calculateCo2eKg)
                ));
    }

    public List<Map.Entry<String, Double>> topEmitters(List<? extends CarbonCalculable> items, int limit) {
        if (items == null || items.isEmpty() || limit <= 0) {
            return Collections.emptyList();
        }

        return groupByTypeAndSum(items).entrySet().stream()
                .sorted(Map.Entry.<String, Double>comparingByValue().reversed())
                .limit(limit)
                .collect(Collectors.toList());
    }
}

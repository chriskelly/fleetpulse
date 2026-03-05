enum BatteryStatus { safe, nearThreshold, replacementPlanningNeeded }

class Battery {
  final String id;
  final String label;
  final double healthPercent;
  final double avgPayloadWeightTons;
  final double temperatureC;
  final double dailyMiles;

  final double capacityKWh;
  final double baseEfficiencyKWhPerMile;
  final double desiredMinRangeMiles;

  const Battery({
    required this.id,
    required this.label,
    required this.healthPercent,
    required this.avgPayloadWeightTons,
    required this.temperatureC,
    required this.dailyMiles,
    required this.capacityKWh,
    required this.baseEfficiencyKWhPerMile,
    required this.desiredMinRangeMiles,
  });

  Battery copyWith({
    String? id,
    String? label,
    double? healthPercent,
    double? avgPayloadWeightTons,
    double? temperatureC,
    double? dailyMiles,
    double? capacityKWh,
    double? baseEfficiencyKWhPerMile,
    double? desiredMinRangeMiles,
  }) {
    return Battery(
      id: id ?? this.id,
      label: label ?? this.label,
      healthPercent: healthPercent ?? this.healthPercent,
      avgPayloadWeightTons: avgPayloadWeightTons ?? this.avgPayloadWeightTons,
      temperatureC: temperatureC ?? this.temperatureC,
      dailyMiles: dailyMiles ?? this.dailyMiles,
      capacityKWh: capacityKWh ?? this.capacityKWh,
      baseEfficiencyKWhPerMile:
          baseEfficiencyKWhPerMile ?? this.baseEfficiencyKWhPerMile,
      desiredMinRangeMiles: desiredMinRangeMiles ?? this.desiredMinRangeMiles,
    );
  }

  /// Current estimated range in miles (dummy placeholder for now).
  double get estimatedRangeMiles {
    // Simple placeholder formula using capacity, efficiency, health, and payload.
    if (baseEfficiencyKWhPerMile <= 0) {
      return 0;
    }
    final baseRange = capacityKWh / baseEfficiencyKWhPerMile;
    final healthFactor = healthPercent.clamp(0, 100) / 100.0;
    // Heavier typical payloads reduce effective range.
    final payloadFactor = (1 - (avgPayloadWeightTons / 40.0) * 0.3).clamp(
      0.7,
      1.0,
    );
    return baseRange * healthFactor * payloadFactor;
  }

  BatteryStatus get status {
    final range = estimatedRangeMiles;
    if (range >= desiredMinRangeMiles * 1.2) {
      return BatteryStatus.safe;
    } else if (range >= desiredMinRangeMiles) {
      return BatteryStatus.nearThreshold;
    } else {
      return BatteryStatus.replacementPlanningNeeded;
    }
  }

  /// High-level status label for display in the UI.
  String get statusLabel {
    switch (status) {
      case BatteryStatus.safe:
        return 'Safe';
      case BatteryStatus.nearThreshold:
        return 'Near threshold';
      case BatteryStatus.replacementPlanningNeeded:
        return 'Replacement planning needed';
    }
  }

  /// Remaining useful miles (dummy placeholder).
  double get remainingUsefulMiles {
    // Placeholder: function of health, temperature, payload, and a nominal 200k miles design life.
    const designLifeMiles = 200000.0;
    final healthFactor = healthPercent.clamp(0, 100) / 100.0;
    // Simple static temperature factor: batteries far from 25°C degrade faster.
    final tempDelta = (temperatureC - 25).abs();
    final tempFactor = (1 - tempDelta * 0.01).clamp(0.7, 1.0);
    // Heavier payloads reduce remaining life.
    final payloadFactor = (1 - (avgPayloadWeightTons / 40.0) * 0.3).clamp(
      0.7,
      1.0,
    );
    return designLifeMiles * healthFactor * tempFactor * payloadFactor;
  }

  /// Estimated years remaining (dummy placeholder).
  double get estimatedYearsRemaining {
    // Use typical daily miles to approximate annual utilization.
    final milesPerYear = dailyMiles * 365;
    final remaining = remainingUsefulMiles;
    if (milesPerYear <= 0) {
      return 0;
    }
    return remaining / milesPerYear;
  }
}

class Battery {
  final double healthPercent;
  final double avgPayloadWeightTons;
  final double temperatureC;
  final double dailyMiles;

  final double capacityKWh;
  final double baseEfficiencyKWhPerMile;
  final double desiredMinRangeMiles;

  const Battery({
    required this.healthPercent,
    required this.avgPayloadWeightTons,
    required this.temperatureC,
    required this.dailyMiles,
    required this.capacityKWh,
    required this.baseEfficiencyKWhPerMile,
    required this.desiredMinRangeMiles,
  });

  Battery copyWith({
    double? healthPercent,
    double? avgPayloadWeightTons,
    double? temperatureC,
    double? dailyMiles,
    double? capacityKWh,
    double? baseEfficiencyKWhPerMile,
    double? desiredMinRangeMiles,
  }) {
    return Battery(
      healthPercent: healthPercent ?? this.healthPercent,
      avgPayloadWeightTons: avgPayloadWeightTons ?? this.avgPayloadWeightTons,
      temperatureC: temperatureC ?? this.temperatureC,
      dailyMiles: dailyMiles ?? this.dailyMiles,
      capacityKWh: capacityKWh ?? this.capacityKWh,
      baseEfficiencyKWhPerMile:
          baseEfficiencyKWhPerMile ?? this.baseEfficiencyKWhPerMile,
      desiredMinRangeMiles:
          desiredMinRangeMiles ?? this.desiredMinRangeMiles,
    );
  }

  /// Current estimated range in miles (dummy placeholder for now).
  double get estimatedRangeMiles {
    // Simple placeholder formula using capacity and efficiency.
    if (baseEfficiencyKWhPerMile <= 0) {
      return 0;
    }
    final baseRange = capacityKWh / baseEfficiencyKWhPerMile;
    final healthFactor = healthPercent.clamp(0, 100) / 100.0;
    return baseRange * healthFactor;
  }

  /// High-level status string e.g. "Green: Safe", "Yellow: Near threshold".
  String get statusLabel {
    final range = estimatedRangeMiles;
    if (range >= desiredMinRangeMiles * 1.2) {
      return 'Green: Safe';
    } else if (range >= desiredMinRangeMiles) {
      return 'Yellow: Near threshold';
    } else {
      return 'Red: Replacement planning needed';
    }
  }

  /// Remaining useful miles (dummy placeholder).
  double get remainingUsefulMiles {
    // Placeholder: function of health, temperature, and a nominal 200k miles design life.
    const designLifeMiles = 200000.0;
    final healthFactor = healthPercent.clamp(0, 100) / 100.0;
    // Simple static temperature factor: batteries far from 25°C degrade faster.
    final tempDelta = (temperatureC - 25).abs();
    final tempFactor = (1 - tempDelta * 0.01).clamp(0.7, 1.0);
    return designLifeMiles * healthFactor * tempFactor;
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

/// Example battery instance used to seed the static UI.
const demoBattery = Battery(
  healthPercent: 92,
  avgPayloadWeightTons: 18,
  temperatureC: 24,
  dailyMiles: 220,
  capacityKWh: 550,
  baseEfficiencyKWhPerMile: 2.1,
  desiredMinRangeMiles: 200,
);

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
    // Placeholder: assume a simple function of health and a nominal 200k miles design life.
    const designLifeMiles = 200000.0;
    final healthFactor = healthPercent.clamp(0, 100) / 100.0;
    return designLifeMiles * healthFactor;
  }

  /// Estimated years remaining (dummy placeholder).
  double get estimatedYearsRemaining {
    // Placeholder: assume 40,000 miles per year average utilization.
    const milesPerYear = 40000.0;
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

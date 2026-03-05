import '../../models/battery.dart';

/// Abstraction for retrieving battery data.
abstract class BatteryRepository {
  Battery loadInitialBattery();
}

/// Mock implementation that returns hard-coded demo data.
class MockBatteryRepository implements BatteryRepository {
  @override
  Battery loadInitialBattery() {
    return const Battery(
      healthPercent: 92,
      avgPayloadWeightTons: 18,
      temperatureC: 24,
      dailyMiles: 220,
      capacityKWh: 550,
      baseEfficiencyKWhPerMile: 2.1,
      desiredMinRangeMiles: 200,
    );
  }
}


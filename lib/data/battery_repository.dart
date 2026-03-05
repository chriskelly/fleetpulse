import '../models/battery.dart';

/// Abstraction for retrieving battery data.
abstract class BatteryRepository {
  Future<Battery> loadInitialBattery();
}

/// Mock implementation that returns hard-coded demo data after a delay.
class MockBatteryRepository implements BatteryRepository {
  @override
  Future<Battery> loadInitialBattery() async {
    await Future<void>.delayed(const Duration(seconds: 1));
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

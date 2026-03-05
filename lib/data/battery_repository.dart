import '../models/battery.dart';

/// Abstraction for retrieving battery data.
abstract class BatteryRepository {
  Future<List<Battery>> loadFleet();
}

/// Mock implementation that returns hard-coded demo data after a delay.
class MockBatteryRepository implements BatteryRepository {
  @override
  Future<List<Battery>> loadFleet() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    return const [
      Battery(
        id: 'battery-101',
        label: 'Battery 101',
        healthPercent: 92,
        avgPayloadWeightTons: 18,
        temperatureC: 24,
        dailyMiles: 220,
        capacityKWh: 550,
        baseEfficiencyKWhPerMile: 2.1,
        desiredMinRangeMiles: 170,
      ),
      Battery(
        id: 'battery-204',
        label: 'Battery 204',
        healthPercent: 88,
        avgPayloadWeightTons: 22,
        temperatureC: 30,
        dailyMiles: 185,
        capacityKWh: 525,
        baseEfficiencyKWhPerMile: 2.15,
        desiredMinRangeMiles: 160,
      ),
      Battery(
        id: 'battery-319',
        label: 'Battery 319',
        healthPercent: 84,
        avgPayloadWeightTons: 28,
        temperatureC: 35,
        dailyMiles: 240,
        capacityKWh: 500,
        baseEfficiencyKWhPerMile: 2.25,
        desiredMinRangeMiles: 205,
      ),
      Battery(
        id: 'battery-442',
        label: 'Battery 442',
        healthPercent: 73,
        avgPayloadWeightTons: 32,
        temperatureC: 38,
        dailyMiles: 260,
        capacityKWh: 470,
        baseEfficiencyKWhPerMile: 2.45,
        desiredMinRangeMiles: 230,
      ),
    ];
  }
}

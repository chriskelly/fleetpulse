import 'package:flutter/material.dart';

import '../../models/battery.dart';
import 'input_panels.dart';
import 'results_card.dart';

class BatteryDashboardScreen extends StatefulWidget {
  const BatteryDashboardScreen({super.key});

  @override
  State<BatteryDashboardScreen> createState() => _BatteryDashboardScreenState();
}

class _BatteryDashboardScreenState extends State<BatteryDashboardScreen> {
  late double _health;
  late double _avgPayloadTons;
  late double _temperatureC;
  late double _dailyMiles;

  late TextEditingController _capacityController;
  late TextEditingController _efficiencyController;
  late TextEditingController _desiredRangeController;

  // Underlying battery instance providing computed, dummy result values.
  late Battery _battery;

  @override
  void initState() {
    super.initState();
    _battery = demoBattery;

    _health = _battery.healthPercent;
    _avgPayloadTons = _battery.avgPayloadWeightTons;
    _temperatureC = _battery.temperatureC;
    _dailyMiles = _battery.dailyMiles;

    _capacityController = TextEditingController(
      text: _battery.capacityKWh.toStringAsFixed(0),
    );
    _efficiencyController = TextEditingController(
      text: _battery.baseEfficiencyKWhPerMile.toStringAsFixed(2),
    );
    _desiredRangeController = TextEditingController(
      text: _battery.desiredMinRangeMiles.toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    _capacityController.dispose();
    _efficiencyController.dispose();
    _desiredRangeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FleetPulse - Battery Overview'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: InputPanels(
                    health: _health,
                    avgPayloadTons: _avgPayloadTons,
                    temperatureC: _temperatureC,
                    dailyMiles: _dailyMiles,
                    capacityController: _capacityController,
                    efficiencyController: _efficiencyController,
                    desiredRangeController: _desiredRangeController,
                    onHealthChanged: (value) {
                      setState(() {
                        _health = value;
                      });
                    },
                    onAvgPayloadChanged: (value) {
                      setState(() {
                        _avgPayloadTons = value;
                      });
                    },
                    onTemperatureChanged: (value) {
                      setState(() {
                        _temperatureC = value;
                      });
                    },
                    onDailyMilesChanged: (value) {
                      setState(() {
                        _dailyMiles = value;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 32),
                SizedBox(
                  width: 360,
                  child: ResultsCard(battery: _battery),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


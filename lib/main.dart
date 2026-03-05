import 'package:flutter/material.dart';

import 'models/battery.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FleetPulse Battery Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const BatteryDashboardScreen(),
    );
  }
}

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
    final theme = Theme.of(context);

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
                Expanded(child: _buildInputPanels(theme)),
                const SizedBox(width: 32),
                SizedBox(
                  width: 360,
                  child: _buildResultsCard(theme),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputPanels(ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Electric Truck Fleet Battery Management',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Configure representative operating conditions and battery parameters for your fleet.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          _buildOperatingConditionsCard(theme),
          const SizedBox(height: 24),
          _buildBatterySpecsCard(theme),
        ],
      ),
    );
  }

  Widget _buildOperatingConditionsCard(ThemeData theme) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Operating Conditions',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            _buildLabeledSlider(
              label: 'Current battery health',
              unit: '%',
              value: _health,
              min: 0,
              max: 100,
              divisions: 20,
              onChanged: (value) {
                setState(() {
                  _health = value;
                });
              },
            ),
            const SizedBox(height: 12),
            _buildLabeledSlider(
              label: 'Average payload weight',
              unit: 'tons',
              value: _avgPayloadTons,
              min: 0,
              max: 40,
              divisions: 40,
              onChanged: (value) {
                setState(() {
                  _avgPayloadTons = value;
                });
              },
            ),
            const SizedBox(height: 12),
            _buildLabeledSlider(
              label: 'Temperature',
              unit: '°C',
              value: _temperatureC,
              min: -20,
              max: 50,
              divisions: 70,
              onChanged: (value) {
                setState(() {
                  _temperatureC = value;
                });
              },
            ),
            const SizedBox(height: 12),
            _buildLabeledSlider(
              label: 'Typical daily miles',
              unit: 'mi/day',
              value: _dailyMiles,
              min: 0,
              max: 500,
              divisions: 50,
              onChanged: (value) {
                setState(() {
                  _dailyMiles = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabeledSlider({
    required String label,
    required String unit,
    required double value,
    required double min,
    required double max,
    required int divisions,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text(
              '${value.toStringAsFixed(0)} $unit',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        Slider(
          value: value.clamp(min, max),
          min: min,
          max: max,
          divisions: divisions,
          label: '${value.toStringAsFixed(0)} $unit',
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildBatterySpecsCard(ThemeData theme) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Battery Specs & Targets',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            _buildLabeledTextField(
              label: 'Battery capacity',
              controller: _capacityController,
              suffixText: 'kWh',
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: false),
            ),
            const SizedBox(height: 12),
            _buildLabeledTextField(
              label: 'Base efficiency',
              controller: _efficiencyController,
              suffixText: 'kWh / mile',
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 12),
            _buildLabeledTextField(
              label: 'Desired minimum acceptable range',
              controller: _desiredRangeController,
              suffixText: 'miles',
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabeledTextField({
    required String label,
    required TextEditingController controller,
    required String suffixText,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            isDense: true,
            border: const OutlineInputBorder(),
            suffixText: suffixText,
          ),
        ),
      ],
    );
  }

  Widget _buildResultsCard(ThemeData theme) {
    final range = _battery.estimatedRangeMiles;
    final status = _battery.statusLabel;
    final remainingMiles = _battery.remainingUsefulMiles;
    final yearsRemaining = _battery.estimatedYearsRemaining;

    final statusColor = _statusColorForLabel(status);

    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Estimated Range',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '${range.toStringAsFixed(0)} miles',
              style: theme.textTheme.displaySmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  status,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Divider(color: theme.dividerColor),
            const SizedBox(height: 16),
            _buildMetricRow(
              theme: theme,
              label: 'Remaining useful miles',
              value: '${remainingMiles.toStringAsFixed(0)} miles',
            ),
            const SizedBox(height: 12),
            _buildMetricRow(
              theme: theme,
              label: 'Estimated years remaining',
              value: yearsRemaining.toStringAsFixed(1),
            ),
            const SizedBox(height: 16),
            Text(
              'Results are illustrative only and based on placeholder assumptions.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricRow({
    required ThemeData theme,
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Color _statusColorForLabel(String status) {
    if (status.startsWith('Green')) {
      return Colors.green;
    }
    if (status.startsWith('Yellow')) {
      return Colors.amber;
    }
    if (status.startsWith('Red')) {
      return Colors.red;
    }
    return Colors.grey;
  }
}


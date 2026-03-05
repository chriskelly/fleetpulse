import 'package:flutter/material.dart';

class InputPanels extends StatelessWidget {
  const InputPanels({
    super.key,
    required this.health,
    required this.avgPayloadTons,
    required this.temperatureC,
    required this.dailyMiles,
    required this.capacityController,
    required this.efficiencyController,
    required this.desiredRangeController,
    required this.onHealthChanged,
    required this.onAvgPayloadChanged,
    required this.onTemperatureChanged,
    required this.onDailyMilesChanged,
  });

  final double health;
  final double avgPayloadTons;
  final double temperatureC;
  final double dailyMiles;

  final TextEditingController capacityController;
  final TextEditingController efficiencyController;
  final TextEditingController desiredRangeController;

  final ValueChanged<double> onHealthChanged;
  final ValueChanged<double> onAvgPayloadChanged;
  final ValueChanged<double> onTemperatureChanged;
  final ValueChanged<double> onDailyMilesChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
              value: health,
              min: 0,
              max: 100,
              divisions: 20,
              onChanged: onHealthChanged,
            ),
            const SizedBox(height: 12),
            _buildLabeledSlider(
              label: 'Average payload weight',
              unit: 'tons',
              value: avgPayloadTons,
              min: 0,
              max: 40,
              divisions: 40,
              onChanged: onAvgPayloadChanged,
            ),
            const SizedBox(height: 12),
            _buildLabeledSlider(
              label: 'Temperature',
              unit: '°C',
              value: temperatureC,
              min: -20,
              max: 50,
              divisions: 70,
              onChanged: onTemperatureChanged,
            ),
            const SizedBox(height: 12),
            _buildLabeledSlider(
              label: 'Typical daily miles',
              unit: 'mi/day',
              value: dailyMiles,
              min: 0,
              max: 500,
              divisions: 50,
              onChanged: onDailyMilesChanged,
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
              controller: capacityController,
              suffixText: 'kWh',
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: false),
            ),
            const SizedBox(height: 12),
            _buildLabeledTextField(
              label: 'Base efficiency',
              controller: efficiencyController,
              suffixText: 'kWh / mile',
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 12),
            _buildLabeledTextField(
              label: 'Desired minimum acceptable range',
              controller: desiredRangeController,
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
}


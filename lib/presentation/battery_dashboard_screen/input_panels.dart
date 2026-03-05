import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../application/fleet/fleet_cubit.dart';
import '../../models/battery.dart';

class InputPanels extends StatelessWidget {
  const InputPanels({
    super.key,
    required this.battery,
  });

  final Battery battery;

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
          _buildOperatingConditionsCard(context, theme),
          const SizedBox(height: 24),
          _buildBatterySpecsCard(context, theme),
        ],
      ),
    );
  }

  Widget _buildOperatingConditionsCard(BuildContext context, ThemeData theme) {
    final cubit = context.read<FleetCubit>();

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
              value: battery.healthPercent,
              min: 0,
              max: 100,
              divisions: 20,
              onChanged: (value) => cubit.updateHealth(battery.id, value),
            ),
            const SizedBox(height: 12),
            _buildLabeledSlider(
              label: 'Average payload weight',
              unit: 'tons',
              value: battery.avgPayloadWeightTons,
              min: 0,
              max: 40,
              divisions: 40,
              onChanged: (value) => cubit.updateAvgPayloadTons(battery.id, value),
            ),
            const SizedBox(height: 12),
            _buildLabeledSlider(
              label: 'Temperature',
              unit: '°C',
              value: battery.temperatureC,
              min: -20,
              max: 50,
              divisions: 70,
              onChanged: (value) => cubit.updateTemperatureC(battery.id, value),
            ),
            const SizedBox(height: 12),
            _buildLabeledSlider(
              label: 'Typical daily miles',
              unit: 'mi/day',
              value: battery.dailyMiles,
              min: 0,
              max: 500,
              divisions: 50,
              onChanged: (value) => cubit.updateDailyMiles(battery.id, value),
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

  Widget _buildBatterySpecsCard(BuildContext context, ThemeData theme) {
    final cubit = context.read<FleetCubit>();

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
              initialValue: battery.capacityKWh.toStringAsFixed(0),
              suffixText: 'kWh',
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: false),
              onChanged: (value) => cubit.updateCapacityKWhFromText(battery.id, value),
            ),
            const SizedBox(height: 12),
            _buildLabeledTextField(
              label: 'Base efficiency',
              initialValue: battery.baseEfficiencyKWhPerMile.toStringAsFixed(2),
              suffixText: 'kWh / mile',
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              onChanged: (value) => cubit.updateBaseEfficiencyFromText(battery.id, value),
            ),
            const SizedBox(height: 12),
            _buildLabeledTextField(
              label: 'Desired minimum acceptable range',
              initialValue: battery.desiredMinRangeMiles.toStringAsFixed(0),
              suffixText: 'miles',
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: false),
              onChanged: (value) =>
                  cubit.updateDesiredMinRangeFromText(battery.id, value),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabeledTextField({
    required String label,
    required String initialValue,
    required String suffixText,
    required ValueChanged<String> onChanged,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 4),
        TextFormField(
          initialValue: initialValue,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            isDense: true,
            border: const OutlineInputBorder(),
            suffixText: suffixText,
          ),
          onChanged: onChanged,
        ),
      ],
    );
  }
}



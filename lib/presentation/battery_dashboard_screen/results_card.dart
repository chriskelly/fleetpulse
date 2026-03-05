import 'package:flutter/material.dart';

import '../../models/battery.dart';
import '../shared/battery_status_style.dart';

class ResultsCard extends StatelessWidget {
  const ResultsCard({
    super.key,
    required this.battery,
  });

  final Battery battery;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final range = battery.estimatedRangeMiles;
    final status = battery.status;
    final statusLabel = battery.statusLabel;
    final remainingMiles = battery.remainingUsefulMiles;
    final yearsRemaining = battery.estimatedYearsRemaining;

    final statusColor = batteryStatusColor(status);

    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              battery.label,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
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
                  statusLabel,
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
                color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.7),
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

}


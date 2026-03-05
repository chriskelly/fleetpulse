import 'package:flutter/material.dart';

import '../../models/battery.dart';

Color batteryStatusColor(BatteryStatus status) {
  switch (status) {
    case BatteryStatus.safe:
      return Colors.green;
    case BatteryStatus.nearThreshold:
      return Colors.amber;
    case BatteryStatus.replacementPlanningNeeded:
      return Colors.red;
  }
}

Color batteryStatusBackgroundColor(
  BuildContext context,
  BatteryStatus status,
) {
  final baseColor = batteryStatusColor(status);
  final scaffoldColor = Theme.of(context).colorScheme.surface;
  return Color.alphaBlend(
    baseColor.withValues(alpha: 0.12),
    scaffoldColor,
  );
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../application/fleet/fleet_cubit.dart';
import '../../models/battery.dart';
import '../shared/battery_status_style.dart';

class HomePageDashboard extends StatelessWidget {
  const HomePageDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('FleetPulse - Fleet Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1480),
            child: BlocBuilder<FleetCubit, FleetState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.hasError) {
                  return _ErrorState(
                    message: state.errorMessage ?? 'Failed to load fleet data.',
                    onRetry: () => context.read<FleetCubit>().loadFleet(),
                  );
                }

                if (state.batteries.isEmpty) {
                  return const _EmptyState();
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Fleet overview',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Monitor battery health across the fleet and open an individual battery dashboard for detailed tuning.',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    const _FleetTableHeader(),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ListView.separated(
                        itemCount: state.batteries.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final battery = state.batteries[index];
                          return _BatteryRow(battery: battery);
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _FleetTableHeader extends StatelessWidget {
  const _FleetTableHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: DefaultTextStyle(
          style: theme.textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w700),
          child: const Row(
            children: [
              _MetricCell(flex: 2, child: Text('Battery')),
              _MetricCell(child: Text('Health')),
              _MetricCell(child: Text('Daily Miles')),
              _MetricCell(child: Text('Est. Range')),
              _MetricCell(flex: 2, child: Text('Status')),
              _MetricCell(child: Text('Useful Miles')),
              _MetricCell(child: Text('Years Left')),
            ],
          ),
        ),
      ),
    );
  }
}

class _BatteryRow extends StatelessWidget {
  const _BatteryRow({required this.battery});

  final Battery battery;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status = battery.status;
    final statusLabel = battery.statusLabel;
    final statusColor = batteryStatusColor(status);

    return Material(
      color: batteryStatusBackgroundColor(context, status),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => context.go('/batteries/${battery.id}'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Row(
            children: [
              _MetricCell(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      battery.label,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      battery.id,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              _MetricCell(
                child: Text('${battery.healthPercent.toStringAsFixed(0)}%'),
              ),
              _MetricCell(
                child: Text('${battery.dailyMiles.toStringAsFixed(0)} mi'),
              ),
              _MetricCell(
                child: Text('${battery.estimatedRangeMiles.toStringAsFixed(0)} mi'),
              ),
              _MetricCell(
                flex: 2,
                child: Text(
                  statusLabel,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              _MetricCell(
                child: Text(
                  '${battery.remainingUsefulMiles.toStringAsFixed(0)} mi',
                ),
              ),
              _MetricCell(
                child: Text(
                  battery.estimatedYearsRemaining.toStringAsFixed(1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricCell extends StatelessWidget {
  const _MetricCell({
    required this.child,
    this.flex = 1,
  });

  final Widget child;
  final int flex;

  @override
  Widget build(BuildContext context) {
    return Expanded(flex: flex, child: child);
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'No batteries available in the fleet.',
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}

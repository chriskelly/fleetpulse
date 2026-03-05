import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../application/fleet/fleet_cubit.dart';
import '../../models/battery.dart';
import 'input_panels.dart';
import 'results_card.dart';

class BatteryDashboardScreen extends StatelessWidget {
  const BatteryDashboardScreen({
    required this.batteryId,
    super.key,
  });

  final String batteryId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FleetCubit, FleetState>(
      builder: (context, state) {
        final battery = context.read<FleetCubit>().batteryById(batteryId);

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () => context.go('/'),
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Back to fleet dashboard',
            ),
            title: Text(
              battery == null
                  ? 'FleetPulse - Battery Overview'
                  : '${battery.label} - Battery Overview',
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1400),
                child: _buildBody(context, state, battery),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    FleetState state,
    Battery? battery,
  ) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.hasError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              state.errorMessage ?? 'Failed to load fleet data.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.read<FleetCubit>().loadFleet(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (battery == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Battery not found in the fleet.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Back to fleet dashboard'),
            ),
          ],
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: InputPanels(
            key: ValueKey(battery.id),
            battery: battery,
          ),
        ),
        const SizedBox(width: 32),
        SizedBox(width: 360, child: ResultsCard(battery: battery)),
      ],
    );
  }
}

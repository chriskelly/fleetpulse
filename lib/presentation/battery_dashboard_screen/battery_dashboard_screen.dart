import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/battery.dart';
import '../../application/battery/battery_cubit.dart';
import 'input_panels.dart';
import 'results_card.dart';

class BatteryDashboardScreen extends StatelessWidget {
  const BatteryDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FleetPulse - Battery Overview')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: BlocBuilder<BatteryCubit, BatteryState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (state.hasError || state.battery == null) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.errorMessage ?? 'Failed to load battery data.',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () =>
                              context.read<BatteryCubit>().loadInitialBattery(),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                final Battery battery = state.battery!;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: InputPanels(battery: battery)),
                    const SizedBox(width: 32),
                    SizedBox(width: 360, child: ResultsCard(battery: battery)),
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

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
      appBar: AppBar(
        title: const Text('FleetPulse - Battery Overview'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: BlocBuilder<BatteryCubit, BatteryState>(
              builder: (context, state) {
                final Battery battery = state.battery;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: InputPanels(battery: battery),
                    ),
                    const SizedBox(width: 32),
                    SizedBox(
                      width: 360,
                      child: ResultsCard(battery: battery),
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


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'application/battery/battery_cubit.dart';
import 'application/battery/battery_repository.dart';
import 'presentation/battery_dashboard_screen/battery_dashboard_screen.dart';

void main() {
  runApp(const FleetPulse());
}

class FleetPulse extends StatelessWidget {
  const FleetPulse({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BatteryCubit(repository: MockBatteryRepository()),
      child: MaterialApp(
        title: 'FleetPulse Battery Manager',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        home: const BatteryDashboardScreen(),
      ),
    );
  }
}

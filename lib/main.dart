import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'application/fleet/fleet_cubit.dart';
import 'data/battery_repository.dart';
import 'presentation/battery_dashboard_screen/battery_dashboard_screen.dart';
import 'presentation/home_page_dashboard/home_page_dashboard.dart';

final GoRouter _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePageDashboard(),
    ),
    GoRoute(
      path: '/batteries/:batteryId',
      builder: (context, state) => BatteryDashboardScreen(
        batteryId: state.pathParameters['batteryId']!,
      ),
    ),
  ],
);

void main() {
  runApp(const FleetPulse());
}

class FleetPulse extends StatelessWidget {
  const FleetPulse({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FleetCubit(repository: MockBatteryRepository()),
      child: MaterialApp.router(
        title: 'FleetPulse Battery Manager',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        routerConfig: _router,
      ),
    );
  }
}

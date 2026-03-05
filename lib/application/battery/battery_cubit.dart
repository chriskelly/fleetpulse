import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/battery.dart';
import '../../data/battery_repository.dart';

class BatteryState {
  final Battery battery;

  const BatteryState({required this.battery});

  BatteryState copyWith({Battery? battery}) {
    return BatteryState(
      battery: battery ?? this.battery,
    );
  }
}

class BatteryCubit extends Cubit<BatteryState> {
  BatteryCubit({required BatteryRepository repository})
      : super(BatteryState(battery: repository.loadInitialBattery()));

  void updateHealth(double value) {
    emit(
      state.copyWith(
        battery: state.battery.copyWith(
          healthPercent: value.clamp(0, 100),
        ),
      ),
    );
  }

  void updateAvgPayloadTons(double value) {
    emit(
      state.copyWith(
        battery: state.battery.copyWith(
          avgPayloadWeightTons: value.clamp(0, 40),
        ),
      ),
    );
  }

  void updateTemperatureC(double value) {
    emit(
      state.copyWith(
        battery: state.battery.copyWith(
          temperatureC: value.clamp(-20, 50),
        ),
      ),
    );
  }

  void updateDailyMiles(double value) {
    emit(
      state.copyWith(
        battery: state.battery.copyWith(
          dailyMiles: value.clamp(0, 500),
        ),
      ),
    );
  }

  void updateCapacityKWhFromText(String text) {
    final parsed = double.tryParse(text);
    if (parsed == null) return;
    emit(
      state.copyWith(
        battery: state.battery.copyWith(
          capacityKWh: parsed.clamp(0, double.infinity),
        ),
      ),
    );
  }

  void updateBaseEfficiencyFromText(String text) {
    final parsed = double.tryParse(text);
    if (parsed == null) return;
    emit(
      state.copyWith(
        battery: state.battery.copyWith(
          baseEfficiencyKWhPerMile: parsed.clamp(0.1, double.infinity),
        ),
      ),
    );
  }

  void updateDesiredMinRangeFromText(String text) {
    final parsed = double.tryParse(text);
    if (parsed == null) return;
    emit(
      state.copyWith(
        battery: state.battery.copyWith(
          desiredMinRangeMiles: parsed.clamp(0, double.infinity),
        ),
      ),
    );
  }
}


import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/battery.dart';
import '../../data/battery_repository.dart';

class BatteryState {
  final Battery? battery;
  final bool isLoading;
  final String? errorMessage;

  const BatteryState({
    this.battery,
    this.isLoading = false,
    this.errorMessage,
  });

  factory BatteryState.initial() => const BatteryState(isLoading: true);

  BatteryState copyWith({
    Battery? battery,
    bool? isLoading,
    String? errorMessage,
  }) {
    return BatteryState(
      battery: battery ?? this.battery,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }

  bool get hasError => errorMessage != null;
}

class BatteryCubit extends Cubit<BatteryState> {
  BatteryCubit({required BatteryRepository repository})
      : _repository = repository,
        super(BatteryState.initial()) {
    loadInitialBattery();
  }

  final BatteryRepository _repository;

  Future<void> loadInitialBattery() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final battery = await _repository.loadInitialBattery();
      emit(
        BatteryState(
          battery: battery,
          isLoading: false,
        ),
      );
    } catch (e) {
      emit(
        BatteryState(
          battery: null,
          isLoading: false,
          errorMessage: 'Failed to load battery data.',
        ),
      );
    }
  }

  void updateHealth(double value) {
    final current = state.battery;
    if (current == null) return;
    emit(
      state.copyWith(
        battery: current.copyWith(healthPercent: value.clamp(0, 100)),
      ),
    );
  }

  void updateAvgPayloadTons(double value) {
    final current = state.battery;
    if (current == null) return;
    emit(
      state.copyWith(
        battery: current.copyWith(
          avgPayloadWeightTons: value.clamp(0, 40),
        ),
      ),
    );
  }

  void updateTemperatureC(double value) {
    final current = state.battery;
    if (current == null) return;
    emit(
      state.copyWith(
        battery: current.copyWith(temperatureC: value.clamp(-20, 50)),
      ),
    );
  }

  void updateDailyMiles(double value) {
    final current = state.battery;
    if (current == null) return;
    emit(
      state.copyWith(
        battery: current.copyWith(dailyMiles: value.clamp(0, 500)),
      ),
    );
  }

  void updateCapacityKWhFromText(String text) {
    final current = state.battery;
    if (current == null) return;
    final parsed = double.tryParse(text);
    if (parsed == null) return;
    emit(
      state.copyWith(
        battery: current.copyWith(
          capacityKWh: parsed.clamp(0, double.infinity),
        ),
      ),
    );
  }

  void updateBaseEfficiencyFromText(String text) {
    final current = state.battery;
    if (current == null) return;
    final parsed = double.tryParse(text);
    if (parsed == null) return;
    emit(
      state.copyWith(
        battery: current.copyWith(
          baseEfficiencyKWhPerMile: parsed.clamp(0.1, double.infinity),
        ),
      ),
    );
  }

  void updateDesiredMinRangeFromText(String text) {
    final current = state.battery;
    if (current == null) return;
    final parsed = double.tryParse(text);
    if (parsed == null) return;
    emit(
      state.copyWith(
        battery: current.copyWith(
          desiredMinRangeMiles: parsed.clamp(0, double.infinity),
        ),
      ),
    );
  }
}

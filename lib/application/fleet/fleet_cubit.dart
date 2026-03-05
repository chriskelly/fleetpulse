import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/battery_repository.dart';
import '../../models/battery.dart';

const Object _errorMessageUnset = Object();

class FleetState {
  final List<Battery> batteries;
  final bool isLoading;
  final String? errorMessage;

  const FleetState({
    this.batteries = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  factory FleetState.initial() => const FleetState(isLoading: true);

  FleetState copyWith({
    List<Battery>? batteries,
    bool? isLoading,
    Object? errorMessage = _errorMessageUnset,
  }) {
    return FleetState(
      batteries: batteries ?? this.batteries,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: identical(errorMessage, _errorMessageUnset)
          ? this.errorMessage
          : errorMessage as String?,
    );
  }

  bool get hasError => errorMessage != null;
}

class FleetCubit extends Cubit<FleetState> {
  FleetCubit({required BatteryRepository repository})
      : _repository = repository,
        super(FleetState.initial()) {
    loadFleet();
  }

  final BatteryRepository _repository;

  Future<void> loadFleet() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final batteries = await _repository.loadFleet();
      emit(
        FleetState(
          batteries: batteries,
          isLoading: false,
        ),
      );
    } catch (_) {
      emit(
        const FleetState(
          batteries: [],
          isLoading: false,
          errorMessage: 'Failed to load fleet data.',
        ),
      );
    }
  }

  Battery? batteryById(String batteryId) {
    for (final battery in state.batteries) {
      if (battery.id == batteryId) {
        return battery;
      }
    }
    return null;
  }

  void updateHealth(String batteryId, double value) {
    _updateBattery(
      batteryId,
      (battery) => battery.copyWith(
        healthPercent: value.clamp(0, 100),
      ),
    );
  }

  void updateAvgPayloadTons(String batteryId, double value) {
    _updateBattery(
      batteryId,
      (battery) => battery.copyWith(
        avgPayloadWeightTons: value.clamp(0, 40),
      ),
    );
  }

  void updateTemperatureC(String batteryId, double value) {
    _updateBattery(
      batteryId,
      (battery) => battery.copyWith(
        temperatureC: value.clamp(-20, 50),
      ),
    );
  }

  void updateDailyMiles(String batteryId, double value) {
    _updateBattery(
      batteryId,
      (battery) => battery.copyWith(
        dailyMiles: value.clamp(0, 500),
      ),
    );
  }

  void updateCapacityKWhFromText(String batteryId, String text) {
    final parsed = double.tryParse(text);
    if (parsed == null) return;

    _updateBattery(
      batteryId,
      (battery) => battery.copyWith(
        capacityKWh: parsed.clamp(0, double.infinity),
      ),
    );
  }

  void updateBaseEfficiencyFromText(String batteryId, String text) {
    final parsed = double.tryParse(text);
    if (parsed == null) return;

    _updateBattery(
      batteryId,
      (battery) => battery.copyWith(
        baseEfficiencyKWhPerMile: parsed.clamp(0.1, double.infinity),
      ),
    );
  }

  void updateDesiredMinRangeFromText(String batteryId, String text) {
    final parsed = double.tryParse(text);
    if (parsed == null) return;

    _updateBattery(
      batteryId,
      (battery) => battery.copyWith(
        desiredMinRangeMiles: parsed.clamp(0, double.infinity),
      ),
    );
  }

  void _updateBattery(
    String batteryId,
    Battery Function(Battery battery) transform,
  ) {
    final index = state.batteries.indexWhere((battery) => battery.id == batteryId);
    if (index == -1) return;

    final updatedBatteries = List<Battery>.from(state.batteries);
    updatedBatteries[index] = transform(updatedBatteries[index]);
    emit(state.copyWith(batteries: updatedBatteries));
  }
}

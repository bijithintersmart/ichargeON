part of 'maintenance_bloc.dart';

@freezed
class MaintenanceState with _$MaintenanceState {
  const factory MaintenanceState.initial() = _Initial;
  const factory MaintenanceState.data({required MaintenanceModel data}) = _Data;
}

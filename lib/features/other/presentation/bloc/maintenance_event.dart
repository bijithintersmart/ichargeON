part of 'maintenance_bloc.dart';

@freezed
class MaintenanceEvent with _$MaintenanceEvent {
  const factory MaintenanceEvent.started() = _Started;
  const factory MaintenanceEvent.getMaintenanceData()=_GetMaintenanceData;
}
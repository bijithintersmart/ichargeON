part of 'rental_bloc.dart';

@freezed
class RentalEvent with _$RentalEvent {
  const factory RentalEvent.started() = _Started;
  const factory RentalEvent.loadRentalHistory() = _LoadRentalHistory;
  const factory RentalEvent.addRentalDispute(
      {required String rentalId, required String reason}) = _addRentalHistory;
}
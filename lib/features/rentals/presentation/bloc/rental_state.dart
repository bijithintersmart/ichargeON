part of 'rental_bloc.dart';

@freezed
class RentalState with _$RentalState {
  const factory RentalState.initial() = _Initial;
  const factory RentalState.loading() = _Loading;
  const factory RentalState.rentalDataLoaded({required List<RentalModel> rentalList}) = _RentalDataLoaded;
  const factory RentalState.error(String? error) = _Error;
}

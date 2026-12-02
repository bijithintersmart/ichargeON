import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/features/rentals/data/models/rental_model.dart';
import 'package:ichargeon/features/rentals/domain/repositories/repository.dart';

part 'rental_event.dart';
part 'rental_state.dart';
part 'rental_bloc.freezed.dart';

class RentalBloc extends Bloc<RentalEvent, RentalState> {
  final RentalRepository rentalRepository;
  RentalBloc({required this.rentalRepository}) : super(_Loading()) {
    List<RentalModel> rentalList = [];
    on<RentalEvent>((event, emit) async {
      await event.when(
          started: () {},
          loadRentalHistory: () async {
            emit(RentalState.loading());
            var result = await rentalRepository.fetchRentalHistory();
            result.fold((error) {
              emit(RentalState.error(error));
            }, (data) {
              rentalList = [];
              rentalList.addAll(data);
              emit(RentalState.rentalDataLoaded(rentalList: rentalList));
            });
          },
          addRentalDispute: (rentalId, reason) async {
            var result = await rentalRepository.addRentalDispute(
              rentalId,
              reason,
            );
            EasyLoading.dismiss();
            result.fold((error) {
              emit(RentalState.error(error));
            }, (data) {
              add(RentalEvent.loadRentalHistory());
              scaffoldToast("Dispute added successfully");
            });
          },
        );
      },
    );
  }
}

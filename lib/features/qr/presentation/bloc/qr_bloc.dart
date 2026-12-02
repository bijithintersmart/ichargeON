import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ichargeon/features/features.dart';
import 'package:ichargeon/features/qr/data/models/qr_model.dart';

part 'qr_event.dart';
part 'qr_state.dart';
part 'qr_bloc.freezed.dart';

class QrBloc extends Bloc<QrEvent, QrState> {
  final QrRepository qrRepository;

  QrBloc({required this.qrRepository}) : super(_ValidateStatus()) {
    on<QrEvent>((event, emit) async {
      await event.when(validateQRCode: (qrData, isReturn) async {
        final result =
            await qrRepository.validateQRCode(data: qrData, isReturn: isReturn);
        result.fold((error) {
          emit(state.copyWith(
            isValid: false,
            errorCode: error,
            refferalAppliedSuccess: false,
            timestamp: DateTime.now().millisecondsSinceEpoch,
          ));
        }, (data) {
          if (data.isScanValid) {
            emit(state.copyWith(
              isValid: data.isScanValid,
              qrValidateResponse: data,
              refferalAppliedSuccess: false,
              timestamp: DateTime.now().millisecondsSinceEpoch,
            ));
          } else {
            emit(state.copyWith(
              isValid: false,
              errorCode:
                  "Scanner device is invalid or wrong. Please try again.",
              refferalAppliedSuccess: false,
              timestamp: DateTime.now().millisecondsSinceEpoch,
            ));
          }
        });
      }, reset: () {
        emit(QrState.validateStatus());
      }, clearReferralError: () {
        emit(state.copyWith(refferalErrorCode: null));
      }, applyRefferal: (QrValidateResponse data) async {
        emit(state.copyWith(
          errorCode: null,
          isRefferalChecking: true,
          refferalAppliedSuccess: false,
          timestamp: DateTime.now().millisecondsSinceEpoch,
        ));
        final result = await qrRepository.applyReferralCode(data);
        result.fold((error) {
          emit(state.copyWith(
            refferalErrorCode: error,
            refferalAppliedSuccess: false,
            isRefferalChecking: false,
            timestamp: DateTime.now().millisecondsSinceEpoch,
          ));
        }, (data) {
          emit(state.copyWith(
            isValid: true,
            refferalAppliedSuccess: data,
            isRefferalChecking: false,
            timestamp: DateTime.now().millisecondsSinceEpoch,
          ));
        });
      });
    });
  }
}

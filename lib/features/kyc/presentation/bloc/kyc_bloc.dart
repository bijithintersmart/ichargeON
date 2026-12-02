import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/features/kyc/data/models/kyc_model.dart';
import 'package:ichargeon/features/kyc/domain/entities/enums.dart';
import 'package:ichargeon/features/kyc/domain/repositories/kyc_repository.dart';
import 'package:ichargeon/features/kyc/presentation/widgets/kyc_dialog.dart';

part 'kyc_event.dart';
part 'kyc_state.dart';
part 'kyc_bloc.freezed.dart';

class KycBloc extends Bloc<KycEvent, KycState> {
  final KycRepository repository;
  List<String> documentPaths = [];
  File? selfieImage;
  KycBloc({required this.repository}) : super(const KycInitial()) {
    KycModel? kycData;
    ProofType? userproofType;
    String? userfullName;
    String? userproofNumber;
    on<KycEvent>(
      (event, emit) async {
        void emitData() {
          emit(
            KycState.loaded(
              kycData: kycData,
              documentPaths: documentPaths,
              selfieImage: selfieImage,
            ),
          );
        }

        await event.when(uploadDocuments: (List<String> docList) {
          documentPaths = [];
          documentPaths.addAll(docList);
          emitData();
        }, captureSelfie: (Uint8List? userSelfie) async {
          selfieImage = null;
          final imgFile = await uint8ListToTempFile(
              userSelfie, "user_${Random(8932).nextInt(12312823)}");
          selfieImage = imgFile;
          emitData();
        }, getKycDetails: () async {
          try {
            emit(KycState.loading());
            var result = await repository.getKycDetails();
            result.fold((error) {
              scaffoldToast(error);
            }, (kyc) {
              if (kyc != null) {
                kycData = kyc;
                if (kycData?.status == "verified") {
                  GlobalLocalStorage()
                      .removeKey(GlobalLocalStorageKeys.VERIFICATION_CHOICE);
                }
              }
            });
          } catch (e, stack) {
            checkExceptionType(
              e,
              stackTrace: stack,
            );
          }
          emitData();
        }, uploadKycDetails: () async {
          if (selfieImage == null ||
              userfullName == null ||
              userproofType == null ||
              userproofNumber == null ||
              documentPaths.isEmpty) {
            scaffoldToast("Please fill in the complete details");
            final result = await KycBottomSheet.show(
              navigatorKey.currentContext!,
              fullname: userfullName,
              proofNumber: userproofNumber,
              type: userproofType,
            );
            if (result == null) {
              return;
            }
            userfullName = result["name"];
            userproofType = result["proof_type"];
            userproofNumber = result["document_number"];
          }
          emit(KycState.loading());
          final updateResult = await repository.updateKycDetails(
            fullName: userfullName!,
            proofType: userproofType!.toJson(),
            proofNumber: userproofNumber!,
            proofDoc: documentPaths.map((e) => File(e)).toList(),
            userSelfie: selfieImage!,
          );

          updateResult.fold(
            (error) => scaffoldToast(error),
            (kyc) => kycData = kyc,
          );
          await GlobalLocalStorage()
              .setString(GlobalLocalStorageKeys.VERIFICATION_CHOICE, "kyc");
          documentPaths = [];
          selfieImage = null;
          emitData();
        }, uploadRejectedKyc: (previousKycId) async {
          if (selfieImage == null ||
              userfullName == null ||
              userproofType == null ||
              userproofNumber == null ||
              documentPaths.isEmpty) {
            scaffoldToast("Please fill in the complete details");
            final result = await KycBottomSheet.show(
              navigatorKey.currentContext!,
              fullname: userfullName,
              proofNumber: userproofNumber,
              type: userproofType,
            );
            if (result == null) {
              return;
            }
            userfullName = result["name"];
            userproofType = result["proof_type"];
            userproofNumber = result["document_number"];
          }
          emit(KycState.loading());
          final updateResult = await repository.updateRejectedKyc(
            previousKycId: previousKycId,
            fullName: userfullName!,
            proofType: userproofType!.toJson(),
            proofNumber: userproofNumber!,
            proofDoc: documentPaths.map((e) => File(e)).toList(),
            userSelfie: selfieImage!,
          );

          updateResult.fold(
            (error) => scaffoldToast(error),
            (kyc) => kycData = kyc,
          );
          documentPaths = [];
          selfieImage = null;
          emitData();
        });
      },
    );
  }
}

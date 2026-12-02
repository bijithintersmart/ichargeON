import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/kyc/data/models/kyc_model.dart';

abstract class KycRepository {
  Future<Either<String, KycModel?>> getKycDetails();
  Future<Either<String, KycModel>> updateKycDetails(
      {required String fullName,
      required String proofType,
      required String proofNumber,
      required List<File> proofDoc,
      required File userSelfie,});
  Future<Either<String, KycModel>> updateRejectedKyc({
    required String fullName,
    required String previousKycId,
    required String proofType,
    required String proofNumber,
    required List<File> proofDoc,
    required File userSelfie,
  });
}

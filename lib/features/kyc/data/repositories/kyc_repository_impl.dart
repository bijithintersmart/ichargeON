import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/kyc/data/datasources/remotedatasources.dart';
import 'package:ichargeon/features/kyc/data/models/kyc_model.dart';
import 'package:ichargeon/features/kyc/domain/repositories/kyc_repository.dart';

class KycRepositoryImpl extends KycRepository {
  final KycRemoteDataSources remoteDataSources;
  KycRepositoryImpl({required this.remoteDataSources});
  @override
  Future<Either<String, KycModel?>> getKycDetails() async {
    return await remoteDataSources.getKycDetails();
  }

  @override
  Future<Either<String, KycModel>> updateKycDetails({
    required String fullName,
    required String proofType,
    required String proofNumber,
    required List<File> proofDoc,
    required File userSelfie,
  }) async {
    return await remoteDataSources.updateKycDetails(
        proofDoc: proofDoc,
        userSelfie: userSelfie,
        proofNumber: proofNumber,
        proofType: proofType,
        fullName: fullName,);
  }

  @override
  Future<Either<String, KycModel>> updateRejectedKyc({
    required String fullName,
    required String previousKycId,
    required String proofType,
    required String proofNumber,
    required List<File> proofDoc,
    required File userSelfie,
  }) async {
    return await remoteDataSources.updateRejectedKyc(
      proofDoc: proofDoc,
      previousKycId: previousKycId,
      userSelfie: userSelfie,
      proofNumber: proofNumber,
      proofType: proofType,
      fullName: fullName,
    );
  }
  
}

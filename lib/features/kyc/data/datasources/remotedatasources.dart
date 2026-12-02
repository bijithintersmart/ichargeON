import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/utils/app_utils/api_client.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/features/kyc/data/models/kyc_model.dart';
import 'package:ichargeon/features/kyc/domain/repositories/kyc_repository.dart';

class KycRemoteDataSources extends KycRepository {
  final ApiClient _client;

  KycRemoteDataSources._(this._client);

  factory KycRemoteDataSources(ApiClient client) {
    return KycRemoteDataSources._(client);
  }

  @override
  Future<Either<String, KycModel?>> getKycDetails() async {
    try {
      var response = await _client.get(ApiEndPoints.kycDetails);
      if (response.statusCode == 200) {
        final data = response.data['data']['kyc_data'];
        if (data!=null){
        return Right(KycModel.fromJson(data));
        } 
      }
    } on DioException catch (e) {
      return Left(getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
    return Right(null);
  }

  @override
  Future<Either<String, KycModel>> updateKycDetails(
     {
    required String fullName,
    required String proofType,
    required String proofNumber,
    required List<File> proofDoc,
    required File userSelfie,
  }) async {
    try {
      var body = FormData.fromMap({
        "full_name": fullName,
        "proof_type": proofType,
        "proof_number": proofNumber,
        "proof_front": await MultipartFile.fromFile(proofDoc[0].path,
            filename: proofDoc[0].path.split('/').last),
        "proof_back": await MultipartFile.fromFile(proofDoc[1].path,
            filename: proofDoc[1].path.split('/').last),
        "photo": await MultipartFile.fromFile(userSelfie.path,
            filename: userSelfie.path.split('/').last),
      });
      var response = await _client.post(ApiEndPoints.kycDetails,data: body,);
      if (response.statusCode == 200) {
        final data = response.data['data']['kyc'];
        return Right(KycModel.fromJson(data));
      }
    } on DioException catch (e) {
      return Left(getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
    return Left(getMessageFromResCode(500));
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
    try {
      var body = FormData.fromMap({
        'kyc_id': previousKycId,
        "full_name": fullName,
        "proof_type": proofType,
        "proof_number": proofNumber,
        "proof_front": await MultipartFile.fromFile(proofDoc[0].path,
            filename: proofDoc[0].path.split('/').last),
        "proof_back": await MultipartFile.fromFile(proofDoc[1].path,
            filename: proofDoc[1].path.split('/').last),
        "photo": await MultipartFile.fromFile(userSelfie.path,
            filename: userSelfie.path.split('/').last),
      });
      var response = await _client.patch(
        ApiEndPoints.kycDetails,
        data: body,
      );
      if (response.statusCode == 200) {
        final data = response.data['data']['kyc'];
        return Right(KycModel.fromJson(data));
      }
    } on DioException catch (e) {
      return Left(getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
    return Left(getMessageFromResCode(500));
  }
}

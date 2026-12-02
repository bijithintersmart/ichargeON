import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/utils/app_utils/api_client.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/features/qr/data/models/qr_model.dart';
import 'package:ichargeon/features/qr/domain/repositories/repository.dart';

class QrRemoteRepository extends QrRepository {
  final ApiClient _client;
  QrRemoteRepository(this._client);
  @override
  Future<Either<String, QrValidateResponse>> validateQRCode({
    required String data,
    required bool isReturn,
  }) async {
    try {
      var query = {
        'device_id': data,
      };
      if (isReturn) {
        query["scan_type"] = 'return';
      }
      var response = await _client.get(
        ApiEndPoints.validateDevice,
        queryParams: query,
      );
      int statusCode = response.statusCode ?? 0;
      if (statusCode >= 200 && statusCode < 300) {
        final QrValidateResponse deviceStatus =
            QrValidateResponse.fromJson(jsonEncode(response.data['data']));
        if (!response.data['data']['is_scan_valid']) {
          return Left(response.data['message'] ?? "Invalid QR code format");
        }
        return Right(deviceStatus);
      } else {
        String errorMessage = response.data['message'] ?? "Invalid QR code";
        if (statusCode == 404) {
          errorMessage = "Device not found";
        } else if (statusCode == 400) {
          errorMessage = "Invalid QR code format";
        } else if (statusCode >= 500) {
          errorMessage = "Server error, please try again later";
        }
        return Left(errorMessage);
      }
    } on DioException catch (e) {
      String errorMessage = e.response?.data?['message'] ?? "Network error";
      if (e.type == DioExceptionType.connectionTimeout) {
        errorMessage = "Connection timeout, please try again";
      } else if (e.type == DioExceptionType.receiveTimeout) {
        errorMessage = "Request timeout, please try again";
      } else if (e.type == DioExceptionType.sendTimeout) {
        errorMessage = "Send timeout, please try again";
      } else if (e.type == DioExceptionType.connectionError) {
        errorMessage = "Connection error, please check your network";
      }
      return Left(errorMessage);
    } catch (e, stackTrack) {
      AppLogger.logError(e);
      AppLogger.logError(stackTrack);
      return Left("An unexpected error occurred: ${e.toString()}");
    } finally {
      EasyLoading.dismiss();
    }
  }

  @override
  Future<Either<String, bool>> applyReferralCode(
      QrValidateResponse data) async {
    try {
      var response = await _client.post(
        ApiEndPoints.refferalCode,
        data: {
          "referel_code": data.refferalCode,
          "device_type": data.deviceType,
          "entity_id": data.entityId
        },
      );
      int statusCode = response.statusCode ?? 0;
      if (statusCode >= 200 && statusCode < 300) {
        return Right(true);
      } else {
        String errorMessage =
            response.data['message'] ?? "Invalid Refferal code";
        if (statusCode == 404) {
          errorMessage = "Device not found";
        } else if (statusCode == 400) {
          errorMessage = "Invalid Refferal code";
        } else if (statusCode >= 500) {
          errorMessage = "Server error, please try again later";
        }
        return Left(errorMessage);
      }
    } on DioException catch (e) {
      String errorMessage = e.response?.data?['message'] ?? "Network error";
      if (e.type == DioExceptionType.connectionTimeout) {
        errorMessage = "Connection timeout, please try again";
      } else if (e.type == DioExceptionType.receiveTimeout) {
        errorMessage = "Request timeout, please try again";
      } else if (e.type == DioExceptionType.sendTimeout) {
        errorMessage = "Send timeout, please try again";
      } else if (e.type == DioExceptionType.connectionError) {
        errorMessage = "Connection error, please check your network";
      }
      return Left(errorMessage);
    } catch (e) {
      return Left("An unexpected error occurred: ${e.toString()}");
    } finally {
      EasyLoading.dismiss();
    }
  }
}

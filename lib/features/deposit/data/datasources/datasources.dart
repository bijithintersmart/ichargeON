import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/utils/app_utils/api_client.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/features/deposit/data/models/deposit_model.dart';
import 'package:ichargeon/features/deposit/domain/repositories/repository.dart';

class DepositRemoteDataSources extends DepositRepository {
  final ApiClient _client;
  DepositRemoteDataSources(this._client);
  @override
  Future<Either<String, DepositHistory>> fetchDepositHistory() async {
    try {
      var response = await _client.get(ApiEndPoints.depositHistory);
      if (response.statusCode == 200) {
        final data = response.data['data']['depositHistories'];
        return Right(DepositHistory.fromJson(data));
      }
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
    return Left(getMessageFromResCode(500));
  }

  @override
  Future<Either<String, bool>> withdrawDeposit(double amount) async {
    try {
      var response = await _client.post(ApiEndPoints.withdrawRequest, data: {
        "amount_to_withdraw": amount,
      });
      if (response.statusCode == 200) {
        return Right(true);
      }
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
    return Left(getMessageFromResCode(500));
  }

  @override
  Future<Either<String, bool>> addDeposit(double amount) async {
    try {
      var response = await _client.patch(ApiEndPoints.addDeposit, data: {
        "amount": amount,
      });
      if (response.statusCode == 200) {
        return Right(true);
      }
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
    return Left(getMessageFromResCode(500));
  }

  @override
  Future<Either<String, String>> createDepositOrder(
      {required String amount}) async {
    try {
      var response = await _client.post(ApiEndPoints.createDepositOrder, data: {
        "amount": double.parse(amount),
      });
      final data = response.data;
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['status']) {
          final orderId = data['data']['order']['orderId'];
          return Right(orderId);
        } else {
          return Left(data?['message'] ??
              getMessageFromResCode(response.statusCode ?? 500));
        }
      } else {
        return Left(data?['message'] ??
            getMessageFromResCode(response.statusCode ?? 500));
      }
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
  }

  @override
  Future<Either<String, bool>> verifyOrder({
    required String razorPayOrderId,
    required String razorPaymentId,
    required String razorPaySignature,
      required double amount 
  }) async {
    try {
      var response = await _client.post(ApiEndPoints.verifyDepositOrder, data: {
        "razorpay_order_id": razorPayOrderId,
        "razorpay_payment_id": razorPaymentId,
        "razorpay_signature": razorPaySignature,
        'amount': amount,
      });
      final data = response.data;
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['status']) {
          return const Right(true);
        } else {
          return Left(data?['message'] ??
              getMessageFromResCode(response.statusCode ?? 500));
        }
      } else {
        return Left(data?['message'] ??
            getMessageFromResCode(response.statusCode ?? 500));
      }
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
  }
}

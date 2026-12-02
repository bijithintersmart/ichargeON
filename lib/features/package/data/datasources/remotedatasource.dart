import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/utils/app_utils/api_client.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/features/package/data/models/package_model.dart';
import 'package:ichargeon/features/package/domain/entities/enum.dart';
import 'package:ichargeon/features/package/domain/entities/overdue.dart';
import 'package:ichargeon/features/package/domain/repositories/package_repository.dart';

class PackageRemoteDatasource extends PackageRepository {
  final ApiClient client;
  PackageRemoteDatasource({required this.client});
  final GlobalLocalStorage localStorage = GlobalLocalStorage();

  @override
  Future<Either<String, List<PackageModel>>> fetchPackageList() async {
    List<PackageModel> packageList = [];
    try {
      var response = await client.get(
        ApiEndPoints.packageListing,
      );
      final data = response.data;
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['status']) {
          data['data']['packages']
              .map((e) => packageList.add(PackageModel.fromJson(e)))
              .toList();
          return Right(packageList);
        } else {
          return Left(data?['message'] ??
              getMessageFromResCode(response.statusCode ?? 500));
        }
      }
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
    return Right(packageList);
  }

  @override
  Future<Either<String, String?>> rentPackage({
    required String boxId,
    required String packageId,
    required String battery,
    required String type,
    required String userHour,
  }) async {
    try {
      if (boxId.isEmpty || packageId.isEmpty) {
        return Left("Some fields are empty please try again");
      }
      var response = await client.post(ApiEndPoints.startRent, data: {
        "battery": battery,
        "box_id": boxId,
        "package_id": packageId,
        "type": type,
      });
      final data = response.data;
      if (data?['status'] == true) {
        return Right("free_order");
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
  Future<Either<String, bool?>> returnPackage({
    required String rentalId,
    required String deviceId,
  }) async {
    try {
      var response = await client.post(ApiEndPoints.returnPackage, data: {
        "rental_id": rentalId,
        'box_id': deviceId,
      });
      final data = response.data;
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['status']) {
          AppLogger.logError("return status :${data['data']['return']}");
          return Right(data['data']['return']);
        } else {
          return Left(data?['message'] ??
              getMessageFromResCode(response.statusCode ?? 500));
        }
      }
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
    return Right(false);
  }

  @override
  Future<Either<String, bool?>> sendPackageOtp({
    required String deviceId,
    OrderType orderType = OrderType.rentalOrder,
  }) async {
    try {
      var response = await client.post(ApiEndPoints.rentSendOtp, data: {
        "device_id": deviceId,
        "context_type": orderType == OrderType.rentalOrder ? "start" : "return"
      });
      final data = response.data;
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['status']) {
          return Right(data['status']);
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
  Future<Either<String, bool>> verifyPackageOtp({
    String? deviceId,
    required String otp,
    OrderType orderType = OrderType.rentalOrder,
    String? rentalId,
  }) async {
    final parsedOtp = int.tryParse(otp.trim());
    if (parsedOtp == null) {
      return const Left("Please enter a valid OTP");
    }
    try {
      var response = await client.put(ApiEndPoints.verifyRentalOtp, data: {
        "device_id": deviceId,
        "otp": parsedOtp,
        "order_type": orderType.value,
        "rental_id": rentalId,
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

  @override
  Future<Either<String, ReturnVerifyResult>> verifyReturnOtp({
    required String deviceId,
    required String otp,
    required String rentalId,
  }) async {
    final parsedOtp = int.tryParse(otp.trim());
    if (parsedOtp == null) {
      return const Left("Please enter a valid OTP");
    }
    try {
      final response = await client.put(ApiEndPoints.verifyRentalOtp, data: {
        "device_id": deviceId,
        "otp": parsedOtp,
        "order_type": OrderType.returnOrder.value,
        "rental_id": int.tryParse(rentalId) ?? 0,
      });
      final data = response.data;
      if ((response.statusCode == 200 || response.statusCode == 201) &&
          data['status'] == true) {
        final d = data['data'] ?? {};
        if (d['is_otp_valid'] == false) return const Left("Invalid OTP");
        return Right(ReturnVerifyResult(
          requiresPayment: d['requires_payment'] == true,
          rentalId: "${d['rental_id'] ?? rentalId}",
          extraCharge: double.tryParse("${d['extra_charge']}") ?? 0,
          extraHours: (d['extra_hours'] as num?)?.toInt() ?? 0,
        ));
      }
      return Left(data?['message'] ??
          getMessageFromResCode(response.statusCode ?? 500));
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
  }

  @override
  Future<Either<String, OverdueOrder>> createOverdueOrder({
    required String rentalId,
  }) async {
    try {
      final response = await client.post(ApiEndPoints.createOverdueOrder,
          data: {"rental_id": int.tryParse(rentalId) ?? 0});
      final data = response.data;
      if ((response.statusCode == 200 || response.statusCode == 201) &&
          data['status'] == true) {
        final o = data['data']['order'];
        return Right(OverdueOrder(
          orderId: "${o['orderId']}",
          currency: "${o['currency'] ?? 'INR'}",
          amount: (o['amount'] as num).toInt(),
        ));
      }
      return Left(data?['message'] ??
          getMessageFromResCode(response.statusCode ?? 500));
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
  }

  @override
  Future<Either<String, String>> createOrder({
    required String amount,
    required String deviceId,
    required String packageId,
    String? code,
    required String deviceType,
    int? userHours,
  }) async {
    try {
      var response = await client.post(ApiEndPoints.createOrder, data: {
        "box_id": deviceId,
        "amount": double.parse(amount),
        "package_id": packageId,
        'code': code,
        "user_hours": userHours,
        "type": deviceType,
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
  }) async {
    try {
      var response = await client.post(ApiEndPoints.verifyOrder, data: {
        "razorpay_order_id": razorPayOrderId,
        "razorpay_payment_id": razorPaymentId,
        "razorpay_signature": razorPaySignature,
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

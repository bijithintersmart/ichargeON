import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/package/data/models/package_model.dart';
import 'package:ichargeon/features/package/domain/entities/enum.dart';
import 'package:ichargeon/features/package/domain/entities/overdue.dart';

abstract class PackageRepository {
  Future<Either<String, List<PackageModel>>> fetchPackageList();

  Future<Either<String, String?>> rentPackage({
    required String boxId,
    required String packageId,
    required String battery,
    required String type,
    required String userHour,
  });
  Future<Either<String, bool?>> sendPackageOtp({
    required String deviceId,
    OrderType orderType = OrderType.rentalOrder,
  });
  Future<Either<String, bool?>> returnPackage({
    required String rentalId,
    required String deviceId,
  });
  Future<Either<String, bool>> verifyPackageOtp(
      {
    String? deviceId,
    required String otp,
    OrderType orderType = OrderType.rentalOrder,
    String? rentalId,
  });
  Future<Either<String, ReturnVerifyResult>> verifyReturnOtp({
    required String deviceId,
    required String otp,
    required String rentalId,
  });
  Future<Either<String, OverdueOrder>> createOverdueOrder({
    required String rentalId,
  });
  Future<Either<String, String>> createOrder(
      {
    required String amount,
    required String deviceId,
    required String packageId,
    String? code,
    required String deviceType,
    int? userHours,
  });
  Future<Either<String, bool>> verifyOrder({
    required String razorPayOrderId,
    required String razorPaymentId,
    required String razorPaySignature,
  });
}

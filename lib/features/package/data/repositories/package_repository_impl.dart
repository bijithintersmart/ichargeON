import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/package/data/datasources/remotedatasource.dart';
import 'package:ichargeon/features/package/data/models/package_model.dart';
import 'package:ichargeon/features/package/domain/entities/enum.dart';
import 'package:ichargeon/features/package/domain/entities/overdue.dart';
import 'package:ichargeon/features/package/domain/repositories/package_repository.dart';

class PackageRepositoryImpl extends PackageRepository {
  final PackageRemoteDatasource packageRemoteDatasource;
  PackageRepositoryImpl({required this.packageRemoteDatasource});

  @override
  Future<Either<String, List<PackageModel>>> fetchPackageList() async {
    return await packageRemoteDatasource.fetchPackageList();
  }

  @override
  Future<Either<String, String?>> rentPackage({
    required String boxId,
    required String packageId,
    required String battery,
    required String type,
    required String userHour,
  }) async {
    return await packageRemoteDatasource.rentPackage(
      boxId: boxId,
      packageId: packageId,
      battery: battery,
      type: type,
      userHour: userHour,
    );
  }

  @override
  Future<Either<String, bool?>> sendPackageOtp({
    required String deviceId,
    OrderType orderType = OrderType.rentalOrder,
  }) async {
    return await packageRemoteDatasource.sendPackageOtp(
      deviceId: deviceId,
      orderType: orderType,
    );
  }

  @override
  Future<Either<String, bool>> verifyPackageOtp({
    String? deviceId,
    required String otp,
    OrderType orderType = OrderType.rentalOrder,
    String? rentalId,
  }) async {
    return await packageRemoteDatasource.verifyPackageOtp(
      deviceId: deviceId,
      otp: otp,
      orderType: orderType,
      rentalId: rentalId,
    );
  }

  @override
  Future<Either<String, ReturnVerifyResult>> verifyReturnOtp({
    required String deviceId,
    required String otp,
    required String rentalId,
  }) async {
    return await packageRemoteDatasource.verifyReturnOtp(
      deviceId: deviceId,
      otp: otp,
      rentalId: rentalId,
    );
  }

  @override
  Future<Either<String, OverdueOrder>> createOverdueOrder({
    required String rentalId,
  }) async {
    return await packageRemoteDatasource.createOverdueOrder(rentalId: rentalId);
  }

  @override
  Future<Either<String, bool?>> returnPackage(
      {
    required String rentalId,
    required String deviceId,
  }) async {
    return await packageRemoteDatasource.returnPackage(
        rentalId: rentalId, deviceId: deviceId
    );
  }

  @override
  Future<Either<String, String>> createOrder(
      {required String amount,
      required String deviceId,
      String? code,
      required String packageId,
      required String deviceType,
      int? userHours}) async {
    return await packageRemoteDatasource.createOrder(
      amount: amount,
      deviceId: deviceId,
      userHours: userHours,
      deviceType: deviceType,
      code: code,
      packageId: packageId,
    );
  }

  @override
  Future<Either<String, bool>> verifyOrder({
    required String razorPayOrderId,
    required String razorPaymentId,
    required String razorPaySignature,
  }) async {
    return await packageRemoteDatasource.verifyOrder(
      razorPayOrderId: razorPayOrderId,
      razorPaymentId: razorPaymentId,
      razorPaySignature: razorPaySignature,
    );
  }
}

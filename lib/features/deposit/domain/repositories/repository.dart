import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/deposit/data/models/deposit_model.dart';

abstract class DepositRepository {
  Future<Either<String,DepositHistory>> fetchDepositHistory();
  Future<Either<String, bool>> withdrawDeposit(double amount);
  Future<Either<String, bool>> addDeposit(double amount);
  Future<Either<String, String>> createDepositOrder({required String amount});
  Future<Either<String, bool>> verifyOrder({
    required String razorPayOrderId,
    required String razorPaymentId,
    required String razorPaySignature,
    required double amount,
  });
}
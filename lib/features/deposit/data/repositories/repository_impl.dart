import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/deposit/data/datasources/datasources.dart';
import 'package:ichargeon/features/deposit/data/models/deposit_model.dart';
import 'package:ichargeon/features/deposit/domain/repositories/repository.dart';

class DepositRepositoryImpl extends DepositRepository {
  final DepositRemoteDataSources _dataSources;
  DepositRepositoryImpl(this._dataSources);

  @override
  Future<Either<String, DepositHistory>> fetchDepositHistory() async {
    return await _dataSources.fetchDepositHistory();
  }

  @override
  Future<Either<String, bool>> withdrawDeposit(double amount) async {
    return await _dataSources.withdrawDeposit(amount);
  }

  @override
  Future<Either<String, bool>> addDeposit(double amount) async {
    return await _dataSources.addDeposit(amount);
  }
  
  @override
  Future<Either<String, String>> createDepositOrder(
      {required String amount}) async {
    return await _dataSources.createDepositOrder(amount: amount);
  }

  @override
  Future<Either<String, bool>> verifyOrder(
      {required String razorPayOrderId,
      required String razorPaymentId,
      required String razorPaySignature,
      required double amount}) async {
    return await _dataSources.verifyOrder(
        razorPayOrderId: razorPayOrderId,
        razorPaymentId: razorPaymentId,
        razorPaySignature: razorPaySignature,
        amount: amount);
  }
}

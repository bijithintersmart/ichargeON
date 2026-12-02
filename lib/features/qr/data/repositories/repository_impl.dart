import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/qr/data/datasources/remotedatasources.dart';
import 'package:ichargeon/features/qr/data/models/qr_model.dart';
import 'package:ichargeon/features/qr/domain/repositories/repository.dart';

class QRRepositoryImpl implements QrRepository {
  final QrRemoteRepository remoteRepository;

  QRRepositoryImpl({required this.remoteRepository});

  @override
  Future<Either<String, QrValidateResponse>> validateQRCode({
    required String data,
    required bool isReturn,
  }) async =>
      await remoteRepository.validateQRCode(data: data, isReturn: isReturn);

  @override
  Future<Either<String, bool>> applyReferralCode(
      QrValidateResponse data) async {
    return await remoteRepository.applyReferralCode(data);
  }
}

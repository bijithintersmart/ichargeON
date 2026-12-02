import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/qr/data/models/qr_model.dart';

abstract class QrRepository {
  Future<Either<String, QrValidateResponse>> validateQRCode({
    required String data,
    required bool isReturn,
  });
  Future<Either<String, bool>> applyReferralCode(QrValidateResponse data); 
}
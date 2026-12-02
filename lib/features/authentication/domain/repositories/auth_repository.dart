import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/authentication/data/model/user/user_model.dart';

abstract class AuthRepository {
  Future<Either<String, bool?>> sentOtp({
    required String phone,
  });
  Future<Either<String, UserModel>> verifyOtp({
    required String phone,
    required String otp,
  });
  Future<Either<String, bool>?> registerUser({
    required String name,
    required String dob,
    File? profileImage,
    String? refferal,
    String? email,
  });
  Future<Either<String, UserModel>> getUserProfile();
  Future<bool> logout();
  Future<bool> deleteUserAccount();
}

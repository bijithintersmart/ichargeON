import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/authentication/data/datasource/remotedatascource.dart';
import 'package:ichargeon/features/authentication/data/model/user/user_model.dart';
import 'package:ichargeon/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  AuthRemoteDatasource authRemoteDatasource;
  AuthRepositoryImpl({required this.authRemoteDatasource});

  @override
  Future<bool> logout() async {
    return await authRemoteDatasource.logout();
  }

  @override
  Future<Either<String, bool?>> sentOtp({required String phone})async {
   return await authRemoteDatasource.sentOtp(phone: phone);
  }

  @override
  Future<Either<String, UserModel>> verifyOtp(
      {required String phone, required String otp}) async{
    return authRemoteDatasource.verifyOtp(phone: phone, otp: otp);
  }
  
  @override
  Future<Either<String, bool>?> registerUser({required String name, required String dob, File? profileImage,String? refferal,String? email})async {
   return await authRemoteDatasource.registerUser(
      name: name,email: email,
      dob: dob,
      image: profileImage, refferal: refferal,
    );
  }
  
  @override
  Future<Either<String, UserModel>> getUserProfile() async {
    return await authRemoteDatasource.getUserProfile();
  }
  
  @override
  Future<bool> deleteUserAccount() async {
    return await authRemoteDatasource.deleteUserAccount();
  }
}

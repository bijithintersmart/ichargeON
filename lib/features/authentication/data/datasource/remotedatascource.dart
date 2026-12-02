import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/inactive_user_dialog.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/utils/app_utils/api_client.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/core/utils/services/notification_service.dart';
import 'package:ichargeon/features/authentication/data/model/user/user_model.dart';
import 'package:ichargeon/features/authentication/domain/entities/enum.dart';

class AuthRemoteDatasource {
  final ApiClient client;
  AuthRemoteDatasource({required this.client});
  final GlobalLocalStorage localStorage = GlobalLocalStorage();

  // Initializes the local storage
  Future<void> _initLocalStorage() async {
    await localStorage.init();
  }

  // Stores data in local storage
  Future<void> storeToLocal(String key, String value) async {
    await _initLocalStorage();
    await localStorage.setString(key, value);
  }

  Future<Either<String, bool?>> sentOtp({
    required String phone,
  }) async {
    try {
      var response = await client.post(ApiEndPoints.sentOtp, data: {
        'mobile': phone,
      });
      final data = response.data;
      if (response.statusCode == 200) {
        if (data['status']) {
          // showToast(data['message']);
          // if (kDebugMode) {
          // Future.delayed(Duration(seconds: 4), () {
          //   showToast(data['data']['otp'] ?? "issue");
          // });
          // }
          return Right(true);
        } else {
          return Left(data?['message'] ??
              getMessageFromResCode(response.statusCode ?? 800));
        }
      }
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 800));
    } catch (e) {
      checkExceptionType(e);
      return Left(getMessageFromResCode(800));
    }
    return Left(getMessageFromResCode(800));
  }

  Future<Either<String, UserModel>> verifyOtp(
      {required String phone, required String otp}) async {
    try {
      var fcm = await NotificationService.instance.getToken();
      var response = await client.post(ApiEndPoints.verifyOtp, data: {
        "mobile": phone,
        "otp": int.parse(otp),
        'fcm_token': fcm
      });
      Map<String, dynamic> data = response.data['data'];
      if (response.statusCode == 200) {
        localStorage.setString(
            GlobalLocalStorageKeys.AUTH_TOKEN, data['token'].toString());
        ApiClient.resetLogoutGuard();
        UserModel user = UserModel.fromJson(data['user']);
        user = user.copyWith(
          isGuest: data['isGuest'],
          kycStatus: KycStatusExtension.fromString(
            data['kyc_status']?.toString().toLowerCase() ?? "pending",
          ),
        );
        localStorage.setString(
            GlobalLocalStorageKeys.AUTH_USER, jsonEncode(user.toJson()));
        localStorage.setBool(GlobalLocalStorageKeys.IS_GUEST, user.isGuest);
        return Right(user);
      }
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 800));
    } catch (e, stackTrace) {
      checkExceptionType(e);
      AppLogger.logError(stackTrace);
      return Left(getMessageFromResCode(800));
    }
    return Left(getMessageFromResCode(800));
  }

  Future<Either<String, UserModel>> getUserProfile() async {
    try {
      var response = await client.get(
        ApiEndPoints.updateProfile,
      );
      Map<String, dynamic> data = response.data['data'];
      if (response.statusCode == 200) {
        UserModel user = UserModel.fromJson(data['user']);
        user = user.copyWith(
          isGuest: data['isGuest'] ?? false,
          kycStatus: KycStatusExtension.fromString(
            (data['kyc_status'] ?? "pending").toString().toLowerCase(),
          ),
        );
        localStorage.setString(
            GlobalLocalStorageKeys.AUTH_USER, jsonEncode(user.toJson()));
        if (user.userPreferredMethod != null) {
          localStorage.setString(GlobalLocalStorageKeys.VERIFICATION_CHOICE,
              user.userPreferredMethod ?? "");
        }
        return Right(user);
      }
    } on DioException catch (e) {
      return Left(
          getMessageFromResCode(e.response?.statusCode ?? 800));
    } catch (e, stackTrace) {
      checkExceptionType(e);
      AppLogger.logError(stackTrace);
      return Left(getMessageFromResCode(800));
    }
    return Left(getMessageFromResCode(800));
  }

  // Registers a new user
  Future<Either<String, bool>?> registerUser({
    required String name,
    required String dob,
    File? image,
    String? refferal,
    String? email,
  }) async {
    try {
      var body = FormData.fromMap({
        "name": name,
        "avatar": image == null
            ? ""
            : await MultipartFile.fromFile(image.path,
                filename: image.path.split('/').last),
        "email": email,
        "dob": dob,
        'referel_code': refferal,
      });
      var response = await client.put(ApiEndPoints.updateProfile, data: body);

      final data = response.data;
      if (response.statusCode == 200) {
        if (data['status']) {
          localStorage.setBool(GlobalLocalStorageKeys.IS_GUEST, false);
          return Right(true);
        } else {
          return Right(false);
        }
      }
    } on DioException catch (e) {
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 800));
    } catch (e) {
      checkExceptionType(e);
      return Left(getMessageFromResCode(800));
    }
    return null;
  }

  Future<bool> logout() async {
    bool success = false;
    try {
      success = await localStorage.clearData();
    } catch (e) {
      log("[Source error auth password reset] $e");
    }
    return success;
  }
  Future<bool> deleteUserAccount() async {
    try {
      var response = await client.delete(
        ApiEndPoints.deleteAccount,
      );
      final data = response.data;
      if (response.statusCode == 200) {
        await localStorage.clearData();
        if (data['status']) {
          showToast("Your account has been deleted successfully");
          return true;
        } else {
          return false;
        }
      }
    } on DioException catch (e) {
      EasyLoading.dismiss();
      final data = e.response?.data;
      final message = data is Map ? data['message']?.toString() : null;
      final code = e.response?.statusCode;
      if (message != null && code != null && code != 401 && code != 422) {
        _showDeleteBlockedDialog(message);
      }
      checkExceptionType(e);
    } catch (e) {
      EasyLoading.dismiss();
      checkExceptionType(e);
    }
    return false;
  }

  void _showDeleteBlockedDialog(String message) {
    final ctx = navigatorKey.currentState?.overlay?.context;
    if (ctx == null) return;
    showDialog(
      context: ctx,
      builder: (dialogContext) => InactiveUserDialog(
        title: "Cannot Delete Account",
        message: message,
        icon: Icons.warning_amber_rounded,
        dismissible: true,
        onOk: () => Navigator.of(dialogContext).pop(),
      ),
    );
  }
}

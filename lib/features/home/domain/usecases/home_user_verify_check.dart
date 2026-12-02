import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/domain/entities/user_role.dart';
import 'package:ichargeon/core/domain/services/user_role_manager.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/features/features.dart';
import 'package:ichargeon/skeleton.dart';

import '../../../qr/data/models/qr_model.dart';

bool homeUserVerifyCheck(
  BuildContext context, {
  QRDataModel? qrData,
  bool homeRoute = true,
  bool isReferralUser = false,
  required String deviceType,
}) {
  final homeBloc = context.read<HomeBloc>();
  final HomeData? homeData = homeBloc.state.homeData;
  if (homeData == null) return false;

  // final userStatus = homeData.userStatus;
  // final double userDeposit =
  //     double.tryParse(userStatus?.depositAmount ?? "0") ?? 0.0;
  // final num requiredDeposit = homeData.verificationMethods?.depositAmount ?? 0;
  final bool isCorporateUser =
      UserRoleManager.instance.currentUserRole == UserRole.corporate;
  // Now no longer user deposit is required
  // final bool isVerified = userDeposit > 0;
  // final bool isVerified = true;

  // --- STEP 1: After scanning QR, decide where to go next ---
  if (isReferralUser || isCorporateUser) {
    navController.updateOnTap(null, index: 3);
    return navigateNewScreen(context, Routes.PACKAGE_LISTING, extra: {
      'device_id': qrData?.deviceId,
      "device_type": qrData?.deviceType,
      "code": qrData?.code,
      'amount': qrData?.outstandingAmount,
      'enable_swap': true,
    });
  }

  // if (!isVerified && deviceType != "corporate") {
  //   final contxt = navigatorKey.currentContext!;
  //   return navigateNewScreen(
  //     contxt,
  //     Routes.HOME_USER_SETUP,
  //     extra: {
  //       'qr_data': qrData,
  //       'deposit_amount': requiredDeposit - userDeposit,
  //       'verification_data': homeData.verificationMethods,
  //       'succes_callback': () {
  //         if (contxt.canPop()) {
  //           contxt.pop();
  //         }
  //         contxt.push(Routes.PACKAGE_LISTING, extra: {
  //           'device_id': qrData?.deviceId,
  //           "device_type": qrData?.deviceType,
  //           'amount': qrData?.outstandingAmount,
  //         });
  //       }
  //     },
  //   );
  // }

  navController.updateOnTap(null, index: 3);
  return navigateNewScreen(context, Routes.PACKAGE_LISTING, extra: {
    'device_id': qrData?.deviceId,
    'amount': qrData?.outstandingAmount,
    "code": qrData?.code,
    "device_type": qrData?.deviceType,
  });
}

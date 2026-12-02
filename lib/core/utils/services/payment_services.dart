import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/features/authentication/data/model/user/user_model.dart';

/// Updated Razorpay Payment Service that works with
/// a backend-generated Order ID.
class AppPaymentServices {
  static final AppPaymentServices _instance = AppPaymentServices._internal();
  factory AppPaymentServices() => _instance;
  AppPaymentServices._internal();

  final Razorpay _razorpay = Razorpay();
  static final ValueNotifier<bool> paymentInProgress = ValueNotifier(false);
  static bool get isPaymentInProgress => paymentInProgress.value;
  static set isPaymentInProgress(bool v) => paymentInProgress.value = v;

  Function(PaymentSuccessResponse response)? _onSuccess;
  Function(PaymentFailureResponse response)? _onError;
  Function(ExternalWalletResponse response)? _onExternalWallet;

  /// Initialize event listeners once
  void _initializeRazorpayListeners() {
    _razorpay.clear();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, (response) {
      isPaymentInProgress = false;
      final success = response as PaymentSuccessResponse;
      if (_onSuccess != null) {
        _onSuccess!(success);
      } else {
        _defaultPaymentSuccess(success);
      }
    });

    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, (response) {
      isPaymentInProgress = false;
      final error = response as PaymentFailureResponse;
      if (_onError != null) {
        _onError!(error);
      } else {
        _defaultPaymentError(error);
      }
    });

    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, (response) {
      final wallet = response as ExternalWalletResponse;
      if (_onExternalWallet != null) {
        _onExternalWallet!(wallet);
      } else {
        _defaultExternalWallet(wallet);
      }
    });
  }

  /// Use this method when you already have an [orderId]
  /// created by your backend.
  Future<void> paymentProvider({
    required String orderId,
    required double amount,
    String currency = AppStringsConstants.currency,
    String description = "Payment for ichargeON Order",
    Function(PaymentFailureResponse response)? paymentErrorResponse,
    Function(ExternalWalletResponse response)? externalWalletSelected,
    Function(PaymentSuccessResponse response)? paymentSuccessResponse,
  }) async {
    if (amount <= 0 || orderId.isEmpty) {
      scaffoldToast("Invalid payment request. Please try again.");
      return;
    }

    // Check network
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity.contains(ConnectivityResult.none)) {
      scaffoldToast("No internet connection. Please check and try again.");
      return;
    }

    // Get user info
    final userJson =
        GlobalLocalStorage().getString(GlobalLocalStorageKeys.AUTH_USER);
    if (userJson == null || userJson.isEmpty) {
      scaffoldToast("User session expired. Please log in again.");
      return;
    }

    final user = UserModel.fromJson(jsonDecode(userJson));

    _onSuccess = paymentSuccessResponse;
    _onError = paymentErrorResponse;
    _onExternalWallet = externalWalletSelected;

    _initializeRazorpayListeners();

    final options = {
      'key': kDebugMode ? dotenv.get('TEST_KEY') : dotenv.get('KEY'),
      'order_id': orderId,
      'amount': (amount).toInt(),
      'currency': currency,
      'name': AppStringsConstants.appName,
      'description': description,
      'prefill': {
        'contact': user.mobile,
        'email': user.email,
      },
      'retry': {'enabled': true, 'max_count': 2},
      'modal': {'confirm_close': true},
      'theme': {'color': "#6ABE55"},
      'method': {
        'card': true,
        'upi': true,
        'netbanking': true,
        'wallet': false,
        'emi': false,
        'paylater': false
      },
    };

    try {
      AppLogger.logInfo("Opening Razorpay with orderId: $orderId");
      isPaymentInProgress = true;
      _razorpay.open(options);
    } on PlatformException catch (e, stackTrace) {
      isPaymentInProgress = false;
      AppLogger.logError("PlatformException: $e");
      AppLogger.logError("StackTrace: $stackTrace");
      scaffoldToast("Unable to start payment. Please try again later.");
    } catch (e, stackTrace) {
      isPaymentInProgress = false;
      checkExceptionType(e, stackTrace: stackTrace);
    }
  }

  void clearPayment() {
    isPaymentInProgress = false;
    _razorpay.clear();
  }

  // Default callbacks
  void _defaultPaymentError(PaymentFailureResponse response) {
    AppLogger.logError("Payment Failed: ${response.message}");
    scaffoldToast("Payment failed. Please try again.");
  }

  void _defaultPaymentSuccess(PaymentSuccessResponse response) {
    AppLogger.logInfo("Payment Successful: ${response.paymentId}");
    scaffoldToast("Payment successful! Thank you for using ichargeON.");
  }

  void _defaultExternalWallet(ExternalWalletResponse response) {
    AppLogger.logInfo("External Wallet Selected: ${response.walletName}");
    ShowDialogs.alertDialog(
      navigatorKey.currentContext!,
      title: const NormalText(
        text: "External Wallet Selected",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 15,
          fontFamily: AppStringsConstants.fontFamily,
          letterSpacing: .8,
        ),
      ),
      content: NormalText(
        text: "${response.walletName}",
        style: const TextStyle(
          fontSize: 13,
          fontFamily: AppStringsConstants.fontFamily,
          letterSpacing: .8,
        ),
      ),
    );
  }
}

import 'package:flutter/foundation.dart';

class ApiConfig {
  // Dev
  static const devUrl = 'https://crm.intersmarthosting.in/icharge/api/v1/';
  static const devImageUrl =
      'https://crm.intersmarthosting.in/icharge/uploads/';

  // Prod
  static const prodUrl = 'https://api.ichargeon.com/api/v1/';
  static const prodImageUrl = 'https://api.ichargeon.com/uploads/';

  static const BASE_URL = kDebugMode ? devUrl : prodUrl;
  static const IMAGE_URL = kDebugMode ? devImageUrl : prodImageUrl;
}

class ApiEndPoints {
  static const String sentOtp = 'auth/send-otp';
  static const String verifyOtp = 'auth/verify-otp';
  static const String updateProfile = 'user/profile';
  static const String home = 'user/home';
  static const String kycDetails = 'user/kyc-details';
  static const String packageListing = 'user/packages';
  static const String search = 'user/locations/search';
  static const String rentalHistory = 'user/rentals-history';
  static const String addDispute = 'user/add-dispute';
  static const String startRent = 'user/start-rent';
  static const String depositHistory = 'user/transaction-history';
  static const String addDeposit = 'user/deposit-amount';
  static const String withdrawRequest = 'user/withdraw-request';
  static const String validateDevice = 'user/validate-device';
  static const String refferalCode = 'user/verify-referelcode';
  static const String complaints = 'user/complaints';
  static const String deleteAccount = 'user/profile';
  static const String rentSendOtp = 'user/rent-start-otp';
  static const String verifyRentalOtp = 'user/verify-rental-otp';
  static const String returnPackage = 'user/return-rent';
  static const String createOrder = 'user/create-order';
  static const String verifyOrder = 'user/verify-order';
  static const String createOverdueOrder = 'user/create-overdue-order';
  static const String createDepositOrder = 'user/create-deposit-order';
  static const String verifyDepositOrder = 'user/verify-deposit-order';
}

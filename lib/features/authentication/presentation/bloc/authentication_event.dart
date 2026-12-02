part of 'authentication_bloc.dart';

@freezed
class AuthenticationEvent with _$AuthenticationEvent {
  const factory AuthenticationEvent.started() = _Started;
  const factory AuthenticationEvent.sentOTP(
      {required String phoneNumber,
      required BuildContext context,
      @Default(true) bool enableNavigation}) = _Login;
  const factory AuthenticationEvent.verifyOTP({
    required String phoneNumber,
    required String otp,
    required BuildContext context,
  }) = _VerifyOTP;
  const factory AuthenticationEvent.registerUser({
    required String name,
    required String dob,
    File? profileImage,
    String? refferal,String? email,
      required BuildContext context,
    @Default(true) bool enableNavigation,
    @Default(false) bool refreshApi,
  }) = _RegisterUser;
  const factory AuthenticationEvent.getUserData() = _GetUserData;
  const factory AuthenticationEvent.deleteAccount() = _DeleteAccount;
  const factory AuthenticationEvent.logout() = _Logout;
}

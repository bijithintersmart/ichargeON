import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:ichargeon/core/domain/entities/user_role.dart';
import 'package:ichargeon/features/home/data/models/home/home_model.dart';

class UserRoleManager {
  static UserRoleManager? _instance;
  static UserRoleManager get instance {
    _instance ??= UserRoleManager._();
    return _instance!;
  }

  UserRoleManager._();

  // ---------------------------------------------------------
  // STORED USER ROLE
  // ---------------------------------------------------------
  UserRole? _currentUserRole;
  UserRole? get currentUserRole => _currentUserRole;

  // Notifier for UI listeners
  final ValueNotifier<UserRole?> _userRoleNotifier = ValueNotifier(null);
  ValueNotifier<UserRole?> get userRoleNotifier => _userRoleNotifier;

  // UI refresh callback
  VoidCallback? _onUserRoleChanged;
  set onUserRoleChanged(VoidCallback? callback) {
    _onUserRoleChanged = callback;
  }

  // ---------------------------------------------------------
  // INTERNAL NOTIFICATION
  // ---------------------------------------------------------
  void _notifyUserRoleChanged(UserRole newRole) {
    _currentUserRole = newRole;
    _userRoleNotifier.value = newRole;
    _onUserRoleChanged?.call();
  }

  // ---------------------------------------------------------
  // DETECT & RETURN ROLE
  // ---------------------------------------------------------
  Future<UserRole> getUserRole({
    HomeData? homeData,
  }) async {
    // Already stored → return immediately
    if (_currentUserRole != null) {
      return _currentUserRole!;
    }

    // Resolve role
    final detectedRole = (homeData?.userStatus?.isCorporate == true)
        ? UserRole.corporate
        : UserRole.individual;

    _currentUserRole = detectedRole;
    _userRoleNotifier.value = detectedRole;

    return detectedRole;
  }

  // ---------------------------------------------------------
  // UPDATE USER ROLE
  // ---------------------------------------------------------
  Future<void> updateUserRole(UserRole newUserRole) async {
    _notifyUserRoleChanged(newUserRole);
  }

  void triggerUIRefresh() {
    _onUserRoleChanged?.call();
  }

  // ---------------------------------------------------------
  // BUSINESS LOGIC HELPERS
  // ---------------------------------------------------------
  bool isDepositRequired(UserRole userRole) {
    return userRole.isIndividual;
  }

  bool needsVerificationFlow({
    required UserRole userRole,
    required bool isUserVerified,
  }) {
    if (userRole.isCorporate) return false;
    return !isUserVerified;
  }

  VerficationMethods getVerificationMethods(
    UserRole userRole,
    VerficationMethods baseMethods,
  ) {
    if (userRole.isCorporate) {
      return baseMethods.copyWith(depositEnabled: false);
    }
    return baseMethods;
  }
}

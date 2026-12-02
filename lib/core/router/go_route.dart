import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/error_handler.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/api_timeout_screen.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/app_error_handler_widget.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/ongoing_order_overlay.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/features/qr/data/models/qr_model.dart';
import 'package:ichargeon/skeleton.dart';
import '../../features/features.dart';
import '../utils/services/global_network_service.dart';

final navigatorKey = GlobalKey<NavigatorState>();
final shellNavigatorKey = GlobalKey<StatefulNavigationShellState>();
final scaffoldKey = GlobalKey<ScaffoldState>();
final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

void resetNavigationToHome() {
  if (shellNavigatorKey.currentState != null) {
    shellNavigatorKey.currentState!.goBranch(0, initialLocation: true);
  }
  navController.reset();
}

abstract class Routes {
  static const String ABOUT = '/about';
  static const String CONTACT_US = '/contact-us';
  static const String EDIT_PROFILE = '/edit-profile';
  static const String HOME = '/home';
  static const String LOGIN = '/login';
  static const String NOTIFICATION = '/notification';
  static const String NOT_INTERNET = '/no-internet';
  static const String ONBOARDING = '/onboarding';
  static const String ONE_TIME_SETUP = '/one-time-setup';
  static const String PAYMENT = '/payment';
  static const String PRIVACY = '/privacy';
  static const String QR = '/qr-screen';
  static const String PROFILE = '/profile';
  static const String RENTAL_HISTORY = '/rental-history';
  static const String SKELETON = '/skeleton';
  static const String HOME_USER_SETUP = '/home-user-setup';
  static const String SPLASH = '/splash';
  static const String TERMS = '/terms';
  static const String VERIFY_OTP = '/verify-otp';
  static const String PACKAGE_LISTING = '/package-listing';
  // static const String PACKAGE_DETAILS = '/package-details';
  static const String SEARCH = '/search';
  static const String API_TIMEOUT_ERROR = '/api-timeout-error';
  static const String KYC = '/kyc';
  static const String ERROR = '/error';
  static const String DEPOSIT = '/deposit';
  static const String COMPLAINT = '/complaint';
  static const String COMPLAINT_DETAILS = '/complaint-details';
  static const String LOCATION = '/location';
  static const String CAMERA = '/camera';
  static const String FORCE_UPDATE = '/force-update';
  static const String MAINTENACE = '/maintenace';
  static const String POWERBANK_OTP = '/powerbank-otp';
  static const String OVERDUE_PAYMENT = '/overdue-payment';
}

Future<bool> _authStatus() async {
  final authToken =
      GlobalLocalStorage().getString(GlobalLocalStorageKeys.AUTH_TOKEN);
  return authToken != null;
}

class AppRouter {
  static final _service = GlobalNetworkService();

  static void initialize() {
    _service.initialize(router);
  }

  static NetworkCubit get networkCubit => _service.networkCubit;

  static final GoRouter router = GoRouter(
    observers: [routeObserver, OngoingModalObserver()],
    navigatorKey: navigatorKey,
    initialLocation: Routes.SPLASH,
    errorBuilder: (context, state) => AppErrorHandlerWidget(
      errorData: ErrorData(
        error: state.error,
        errorType: "Navigation Error",
      ),
    ),
    redirect: (context, state) async {
      final auth = await _authStatus();
      final isPublicRoute = {
        Routes.SPLASH,
        Routes.ONBOARDING,
        Routes.LOGIN,
        Routes.ONE_TIME_SETUP,
        Routes.VERIFY_OTP,
        Routes.API_TIMEOUT_ERROR,
        Routes.ERROR,
        Routes.NOT_INTERNET,
      }.contains(state.matchedLocation);
      if (!auth && !isPublicRoute) return Routes.LOGIN;
      return null;
    },
    routes: [
      GoRoute(
        path: Routes.SPLASH,
        name: Routes.SPLASH,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.ONBOARDING,
        name: Routes.ONBOARDING,
        builder: (_, __) => OnBoardingScreen(),
      ),
      GoRoute(
        path: Routes.LOGIN,
        name: Routes.LOGIN,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.VERIFY_OTP,
        name: Routes.VERIFY_OTP,
        builder: (_, state) =>
            VerifyOtpScreen(phone: (state.extra as String?) ?? ""),
      ),
      GoRoute(
        path: Routes.ONE_TIME_SETUP,
        name: Routes.ONE_TIME_SETUP,
        builder: (_, state) => OneTimeSetup(userData: state.extra as UserModel),
      ),
      StatefulShellRoute(
        parentNavigatorKey: navigatorKey,
        key: shellNavigatorKey,
        builder: (context, state, navigationShell) {
          return Skeleton(navigationShell: navigationShell);
        },
        navigatorContainerBuilder: (context, navigationShell, children) {
          return Builder(
            builder: (_) => IndexedStack(
              index: navigationShell.currentIndex,
              children: children,
            ),
          );
        },
        branches: [
          StatefulShellBranch(observers: [OngoingModalObserver()], routes: [
            GoRoute(
              path: Routes.HOME,
              name: Routes.HOME,
              builder: (_, __) {
                // final int timestamp = DateTime.now().millisecondsSinceEpoch;
                return HomeScreen(
                    // key: ValueKey(timestamp),
                );
              },
            ),
            GoRoute(
              path: Routes.RENTAL_HISTORY,
              name: Routes.RENTAL_HISTORY,
              builder: (_, __) => const RentalScreen(),
            ),
            GoRoute(
              path: Routes.PROFILE,
              name: Routes.PROFILE,
              builder: (_, __) => const ProfileScreen(),
            ),
            GoRoute(
              path: Routes.LOCATION,
              name: Routes.LOCATION,
              builder: (_, state) => LocationPermissionScreen(),
            ),
            GoRoute(
              path: Routes.CAMERA,
              name: Routes.CAMERA,
              builder: (_, state) => CameraPermissionScreen(),
            ),
            GoRoute(
              path: Routes.SEARCH,
              name: Routes.SEARCH,
              builder: (_, state) => SearchScreen(
                heroTag: (state.extra as String?) ?? "search_bar",
              ),
            ),
            GoRoute(
              path: Routes.KYC,
              name: Routes.KYC,
              builder: (_, __) => const KycScreen(),
            ),
          ]),
        ],
      ),
      GoRoute(
        path: Routes.QR,
        name: Routes.QR,
        builder: (_, state) {
          final data = state.extra as QRDataModel?;
          final key = DateTime.now().toIso8601String();
          AppLogger.logInfo("QR Screen Key: $key");
          return QRViewScreen(
            qrData: data,
            key: ValueKey(key),
          );
        },
      ),
      GoRoute(
          path: Routes.HOME_USER_SETUP,
          name: Routes.HOME_USER_SETUP,
          builder: (_, state) {
            final data = state.extra as Map<String, dynamic>?;
            return HomeUserSetup(
              qrData: data?['data'],
              methods: data?['verification_data'] as VerficationMethods?,
              onSuccess: data?['succes_callback'],
              depositAmount: data?['deposit_amount'],
            );
          }),
      GoRoute(
          path: Routes.PACKAGE_LISTING,
          name: Routes.PACKAGE_LISTING,
          builder: (_, state) {
            final data = state.extra as Map<String, dynamic>?;
            return PackageListingScreen(
              deviceId: data?['device_id'] ?? "",
              deviceType: data?['device_type'] ?? "",
              code: data?['code'],
              pendingAmount: data?['amount'] ?? 0.0,
            );
          }),
      // GoRoute(
      //   path: Routes.PACKAGE_DETAILS,
      //   name: Routes.PACKAGE_DETAILS,
      //   builder: (_, state) => PackageDetails(
      //     enableSwap: (state.extra as bool?) ?? false,
      //   ),
      // ),
      GoRoute(
        path: Routes.DEPOSIT,
        name: Routes.DEPOSIT,
        builder: (_, __) => const DepositScreen(),
      ),
      GoRoute(
        path: Routes.COMPLAINT,
        name: Routes.COMPLAINT,
        builder: (_, __) => const ComplaintRegisterScreen(),
      ),
      GoRoute(
        path: Routes.COMPLAINT_DETAILS,
        name: Routes.COMPLAINT_DETAILS,
        builder: (_, state) => TicketDetailsScreen(
          ticket: state.extra as TicketModel,
        ),
      ),
      GoRoute(
        path: Routes.FORCE_UPDATE,
        name: Routes.FORCE_UPDATE,
        builder: (_, state) {
          return ForceUpdateScreen(
            data: state.extra as MaintenanceModel?,
          );
        },
      ),
      GoRoute(
        path: Routes.MAINTENACE,
        name: Routes.MAINTENACE,
        builder: (_, state) => MaintenanceScreen(
          data: state.extra as MaintenanceModel?,
        ),
      ),
      GoRoute(
        path: Routes.POWERBANK_OTP,
        name: Routes.POWERBANK_OTP,
        builder: (_, state) {
          final data = state.extra as Map<String, dynamic>?;
          return PowerbankOtpScreen(
            onGoingData: _asOnGoingRental(data?['onGoingData']),
            deviceId: data?['deviceId'] as String?,
            deviceType: data?['deviceType'] as String?,
            couponCode: data?['couponCode'] as String?,
          );
        },
      ),
      GoRoute(
        path: Routes.OVERDUE_PAYMENT,
        name: Routes.OVERDUE_PAYMENT,
        builder: (_, state) {
          final data = state.extra as Map<String, dynamic>?;
          return OverduePaymentScreen(
            rentalId: "${data?['rentalId'] ?? ''}",
            extraCharge: (data?['extraCharge'] as num?)?.toDouble() ?? 0,
            extraHours: (data?['extraHours'] as num?)?.toInt() ?? 0,
          );
        },
      ),
      GoRoute(
        path: Routes.NOT_INTERNET,
        builder: (_, __) => const NoInternetScreen(),
      ),
      GoRoute(
        path: Routes.ERROR,
        builder: (_, state) =>
            AppErrorHandlerWidget(errorData: state.extra as ErrorData),
      ),
      GoRoute(
        path: Routes.API_TIMEOUT_ERROR,
        builder: (_, state) => ApiTimeoutErrorScreen(),
      ),
    ],
  );
}

// GoRoute _buildSlidePageRoute(String path, Widget screen) {
//   return GoRoute(
//     path: path,
//     name: path,
//     pageBuilder: (context, state) {
//       final slideFromLeft = state.extra as bool? ?? false;
//       return CustomTransitionPage(
//         key: state.pageKey,
//         child: screen,
//         transitionDuration: const Duration(milliseconds: 350),
//         transitionsBuilder: (context, animation, secondaryAnimation, child) {
//           final beginOffset =
//               slideFromLeft ? const Offset(-1, 0) : const Offset(1, 0);
//           final offsetAnimation =
//               animation.drive(Tween(begin: beginOffset, end: Offset.zero));
//           return SlideTransition(position: offsetAnimation, child: child);
//         },
//       );
//     },
//   );
// }

/// `extra` can come back as a plain Map after route/state restoration
/// (it gets JSON-encoded), so accept both shapes instead of hard-casting.
OnGoingRental? _asOnGoingRental(Object? value) {
  if (value is OnGoingRental) return value;
  if (value is Map) {
    try {
      return OnGoingRental.fromJson(Map<String, dynamic>.from(value));
    } catch (_) {}
  }
  return null;
}

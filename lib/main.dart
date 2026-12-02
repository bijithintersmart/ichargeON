import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:ichargeon/containers.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/app_utils/error_handler.dart'
    hide checkExceptionType;
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/ongoing_order_overlay.dart';
import 'package:ichargeon/core/utils/services/notification_service.dart';
import 'package:sizer/sizer.dart';
import 'package:stack_trace/stack_trace.dart';

import 'core/theme/app_theme.dart';
import 'features/features.dart';

void main() {
  final errorHandler = AppErrorHandler();
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await initializeAppConfig();
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    errorHandler.initialize();
    runApp(const MyApp());
  }, (error, stackTrace) {
    Chain.capture(() {
      errorHandler.handleError(
        error,
        stackTrace,
        errorType: getExceptionType(error),
      );
    });
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    AppRouter.initialize();
    _initNotificationService();
    super.initState();
  }

  Future<void> _initNotificationService() async {
    await NotificationService.instance.init(AppRouter.router);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthenticationBloc(
            authRepository: locator(),
          ),
        ),
        BlocProvider(
          create: (context) => HomeBloc(homeRepository: locator())
            ..add(
              HomeEvent.initialize(),
            ),
        ),
        BlocProvider(
          create: (context) => KycBloc(
            repository: locator(),
          ),
        ),
        BlocProvider(
          create: (context) => PackageBloc(
            packageRepository: locator(),
          ),
        ),
        BlocProvider<MaintenanceBloc>(
          create: (context) => MaintenanceBloc(),
        ),
        BlocProvider(
          create: (context) => RentalBloc(
            rentalRepository: locator(),
          ),
        ),
        BlocProvider(
          create: (context) => DepositBloc(
            depositRepository: locator(),
          ),
        ),
        BlocProvider(
          create: (context) => QrBloc(
            qrRepository: locator(),
          ),
        ),
        BlocProvider(
          create: (context) => ComplaintBloc(
            repository: locator(),
          ),
        ),
      ],
      child: BlocProvider.value(
        value: AppRouter.networkCubit,
        child: Sizer(builder: (context, orientation, screenType) {
          return MaterialApp.router(
              darkTheme: AppTheme.darkTheme,
              themeMode: ThemeMode.dark,
              debugShowCheckedModeBanner: false,
              routerConfig: AppRouter.router,
              builder: EasyLoading.init(builder: (context, child) {
                return OngoingOrderOverlay(child: child ?? const SizedBox());
              }));
        }),
      ),
    );
  }
}

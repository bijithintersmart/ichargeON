// ignore_for_file: use_build_context_synchronously
import 'dart:convert';

import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/app_updater.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/bg_scaffold.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/features/authentication/data/model/user/user_model.dart';
import 'package:shorebird_code_push/shorebird_code_push.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final updater = ShorebirdUpdater();

  final GlobalLocalStorage _localStorage = GlobalLocalStorage();

  @override
  void didChangeDependencies() {
    FocusScope.of(context).unfocus();
    super.didChangeDependencies();
  }

  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.primary,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    startTimer();
    _checkForUpdates();
    super.initState();
  }

  Future<void> startTimer() async {
    await _localStorage.init();
    SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(statusBarColor: AppColors.primary));
    bool? firstTime =
        _localStorage.getBool(GlobalLocalStorageKeys.FIRST_LAUNCH);
    String? token = _localStorage.getString(GlobalLocalStorageKeys.AUTH_TOKEN);
    bool isGuest =
        _localStorage.getBool(GlobalLocalStorageKeys.IS_GUEST) ?? true;
    await Future.delayed(const Duration(seconds: 2));
    if (firstTime == null && token == null) {
      context.go(Routes.ONBOARDING);
      await _localStorage.setBool(GlobalLocalStorageKeys.FIRST_LAUNCH, false);
    } else if (token == null || token.isEmpty) {
      context.go(Routes.LOGIN);
    } else if (isGuest) {
      final user =
          _localStorage.getString(GlobalLocalStorageKeys.AUTH_USER) ?? "";
      if (user.isNotEmpty) {
        context.go(Routes.ONE_TIME_SETUP,
            extra: UserModel.fromJson(jsonDecode(user)));
      }
    } else {
      if (mounted) {
        context.go(Routes.HOME);
      }
    }
  }

  Future<void> _checkForUpdates() async {
    await checkAndShowUpdateDialog(context);
  }

  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      body: Center(
        child: SvgPicture.asset(AppSvgs.logo),
      ),
      floatingActionButton: Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).size.width * .35),
        child: SvgPicture.asset(
          AppSvgs.poweredBy,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

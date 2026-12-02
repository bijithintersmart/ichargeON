import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/constant/numerals.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/services/location_services.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/utils/app_utils/app_life_cylcle_util.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';

class LocationPermissionScreen extends StatefulWidget {
  const LocationPermissionScreen({super.key});

  @override
  State<LocationPermissionScreen> createState() =>
      _LocationPermissionScreenState();
}

class _LocationPermissionScreenState extends State<LocationPermissionScreen> {
  static Color primaryColor = AppColors.secondary;
  static const Color darkBackgroundColor = Color(0xFF121212);

  @override
  void initState() {
    super.initState();
    AppLifecycleUtil.instance.resetOnResume();
    AppLifecycleUtil.instance.listen(
      onResume: () {
        if (mounted) {
          context.read<HomeBloc>().add(HomeEvent.getCurrentLocation());
        }
      },
    );
  }

  Future<void> _openAppSettingsManually() async {
    // final status = 
    await openAppSettings();
    // if (status && mounted && GoRouter.of(context).canPop()) {
    //   GoRouter.of(context).pop();
    // }
  }

  // Future<void> _openLocationSearch() async {
  //   final location = await GoRouter.of(context).push(
  //     Routes.SEARCH,
  //     extra: "location_permission",
  //   );
  //   if (location is Location && mounted) {
  //     if (GoRouter.of(context).canPop()) {
  //       GoRouter.of(context).pop();
  //     }
  //     context
  //         .read<HomeBloc>()
  //         .add(HomeEvent.updateUserCurrentLocaton(location));
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) {},
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [darkBackgroundColor, Color(0xFF1A1A1A)],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: appBarHeight,
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: primaryColor.withValues(alpha: 0.2),
                                blurRadius: 80,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                        ),
                        ShaderMask(
                          shaderCallback: (Rect bounds) {
                            return LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                primaryColor,
                                primaryColor
                                    .withGreen(primaryColor.g.toInt() - 40)
                              ],
                            ).createShader(bounds);
                          },
                          child: Icon(
                            Icons.my_location,
                            size: 100,
                            color: Colors.white,
                          ),
                        ),
                        Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: primaryColor.withValues(alpha: 0.3),
                              width: 2,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 50),
                    const NormalText(
                      text: 'Location Permission Required',
                      style: TextStyle(
                        fontFamily: AppStringsConstants.fontFamily,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const NormalText(
                      text:
                          'To give you the best experience, we need access to your location.\n\nThis helps us show stations near you, offer directions, and allow you to scan and start charging quickly. Without it, key features may not be available.',
                      align: TextAlign.center,
                      maxLine: 10,
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: AppStringsConstants.fontFamily,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 42),
                    ElevatedButton(
                      onPressed: _openAppSettingsManually,
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        minimumSize: const Size(double.infinity, 56),
                        elevation: 3,
                      ),
                      child: const NormalText(
                        text: 'Open Settings to Enable Location',
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: AppStringsConstants.fontFamily,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const NormalText(
                      text:
                          'If you enable location permissions, you can retry again.',
                      align: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        fontFamily: AppStringsConstants.fontFamily,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        LocationService().updateLocationRequest();
                        LocationService().updateNavigatedToLocationSettings();
                        GoRouter.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        minimumSize: const Size(double.infinity, 56),
                        elevation: 3,
                      ),
                      child: const NormalText(
                        text: 'Retry',
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: AppStringsConstants.fontFamily,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.grey,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: NormalText(
                            text:
                                'Some features like viewing nearby charging options or quickly scanning at a station may not work without location access. You can still browse other sections of the app.',
                            maxLine: 5,
                            align: TextAlign.start,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                              fontFamily: AppStringsConstants.fontFamily,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

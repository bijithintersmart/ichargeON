import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';

class NoChargingStationDialog extends StatelessWidget {
  const NoChargingStationDialog({super.key});
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) {},
      child: Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: ThemeData.dark().colorScheme.copyWith(
                primary: AppColors.secondary,
                onPrimary: Colors.white,
                surface: Color(0xFF1E1E1E),
                onSurface: Colors.white,
              ),
          textTheme: ThemeData.dark().textTheme.apply(
                bodyColor: Colors.white,
                displayColor: Colors.white,
              ),
          dialogTheme: DialogThemeData(backgroundColor: Color(0xFF121212)),
        ),
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          titlePadding: EdgeInsets.all(16.0),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: Colors.red.withValues(alpha: 0.2),
                radius: 32,
                child: Icon(
                  Icons.power_off_rounded,
                  color: Colors.red,
                  size: 40.0,
                ),
              ).animate().fadeIn(duration: 300.ms).scaleXY(
                  begin: 0.9, end: 1, duration: 300.ms, curve: Curves.easeOut),
              SizedBox(height: 16.0),
              Text(
                'No Charging Station Nearby',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22.0,
                ),
              ).animate().fadeIn(delay: 100.ms, duration: 250.ms),
              SizedBox(height: 8.0),
              Text(
                'Unable to find power bank stations in your area',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.0,
                  color: Colors.white70,
                  fontWeight: FontWeight.normal,
                ),
              ).animate().fadeIn(delay: 150.ms, duration: 250.ms),
            ],
          ),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Location info
                Container(
                  padding: EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.gps_fixed,
                        color: Colors.white,
                        size: 24.0,
                      ),
                      SizedBox(width: 12.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Current Location',
                              style: TextStyle(
                                fontSize: 15.0,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'No charging station nearby',
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),

                    ],
                  ),
                ).animate().fadeIn(delay: 200.ms, duration: 250.ms),
                SizedBox(height: 20.0),
                Row(
                  children: [
                    Icon(
                      Icons.lightbulb_outline,
                      size: 16.0,
                      color: Colors.white70,
                    ),
                    SizedBox(width: 8.0),
                    Expanded(
                      child: Text(
                        'Try selecting a different area or exit the application',
                        style: TextStyle(
                          fontSize: 13.0,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 400.ms, duration: 300.ms),
              ],
            ),
          ),
          actionsPadding:
              EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
            TextButton.icon(
              style: TextButton.styleFrom(
                  side: BorderSide(
                    color: AppColors.secondary,
                    width: 1,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10))),
              onPressed: () {
                SystemNavigator.pop();
              },
              icon: Icon(Icons.close_rounded, size: 18),
              label: Text(
                'Exit App',
                style: TextStyle(color: Colors.white70),
              ),
            ).animate().fadeIn(delay: 450.ms, duration: 250.ms),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              ),
              onPressed: () {
                Navigator.of(context).pop(true);
                context.push(Routes.SEARCH);
              },
              icon: Icon(Icons.my_location_rounded, size: 18),
              label: Text(
                'Change Location',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
                .animate()
                .fadeIn(delay: 450.ms, duration: 250.ms)
                .animate(
                    delay: 500.ms,
                    onPlay: (controller) => controller.repeat(reverse: true))
                .shimmer(
                    duration: 1500.ms,
                    color: Colors.white.withValues(alpha: 0.5)),
          ],
        ),
      ),
    );
  }
}

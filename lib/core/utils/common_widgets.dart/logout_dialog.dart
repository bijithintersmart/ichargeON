import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/features/authentication/presentation/bloc/authentication_bloc.dart';

class LogoutDialog extends StatelessWidget {
  LogoutDialog({super.key});
  final Color primaryColor = AppColors.secondary;
  final Color darkBackground = Color(0xFF212121);
  final Color surfaceColor = Color(0xFF2C2C2C);
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        decoration: BoxDecoration(
          color: darkBackground,
          borderRadius: BorderRadius.circular(20),
          border:
              Border.all(color: primaryColor.withValues(alpha: 0.4), width: 1),
        ),
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.logout_rounded,
              size: 44,
              color: primaryColor,
            ),
            SizedBox(height: 20),
            Text(
              "Sign Out",
              style: TextStyle(
                fontFamily: AppStringsConstants.fontFamily,
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              "Are you sure you want to sign out? You'll need to sign in again to access your account.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppStringsConstants.fontFamily,
                color: Colors.white70,
                fontSize: 14,
                height: 1.3,
              ),
            ),
            SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      backgroundColor: surfaceColor,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        fontFamily: AppStringsConstants.fontFamily,
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      context
                          .read<AuthenticationBloc>()
                          .add(AuthenticationEvent.logout());
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "Sign Out",
                      style: TextStyle(
                        fontFamily: AppStringsConstants.fontFamily,
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

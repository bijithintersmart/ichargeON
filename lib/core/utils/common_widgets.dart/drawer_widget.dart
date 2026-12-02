import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/domain/entities/user_role.dart';
import 'package:ichargeon/core/domain/services/user_role_manager.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/logout_dialog.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:url_launcher/url_launcher.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  UserRole? userRole;
  @override
  void initState() {
    super.initState();
    getRole();
  }

  Future<void> getRole() async {
    userRole = UserRoleManager.instance.currentUserRole;
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> urlLauncher(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (e, s) {
      AppLogger.logError(e);
      AppLogger.logError(s);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = AppColors.secondary;
    final Color darkBackground = Color(0xFF212121);
    final Color surfaceColor = Color(0xFF2C2C2C);
    // final bool isIndividual = userRole?.isIndividual ?? false;
    return Drawer(
      backgroundColor: darkBackground,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawerHeader(
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppSvgs.logoWithText,
                          colorFilter:
                              ColorFilter.mode(primaryColor, BlendMode.srcIn),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // if (isIndividual)
                    //   _buildDrawerItem(
                    //     context: context,
                    //     icon: Icons.account_balance_wallet_outlined,
                    //     title: "Joining Fees",
                    //     primaryColor: primaryColor,
                    //     onTap: () {
                    //       Navigator.of(context).pop();
                    //       context.push(Routes.DEPOSIT);
                    //     },
                    //   ),
                    _buildDrawerItem(
                      context: context,
                      icon: Icons.bug_report,
                      title: "Complaint Register",
                      primaryColor: primaryColor,
                      onTap: () {
                        Navigator.of(context).pop();
                        context.push(Routes.COMPLAINT);
                      },
                    ),
                    _buildDrawerItem(
                      context: context,
                      icon: Icons.gavel_outlined,
                      title: "TERMS",
                      primaryColor: primaryColor,
                      onTap: () {
                        Navigator.of(context).pop();
                        urlLauncher(
                            'https://www.ichargeon.com/terms-conditions');
                      },
                    ),
                    _buildDrawerItem(
                      context: context,
                      icon: Icons.quiz_outlined,
                      title: "FAQ",
                      primaryColor: primaryColor,
                      onTap: () {
                        Navigator.of(context).pop();
                        urlLauncher('https://www.ichargeon.com/faq');
                      },
                    ),
                    _buildDrawerItem(
                      context: context,
                      icon: Icons.policy_outlined,
                      title: "POLICIES",
                      primaryColor: primaryColor,
                      onTap: () {
                        Navigator.of(context).pop();
                        urlLauncher('https://www.ichargeon.com/privacy-policy');
                      },
                    ),
                    _buildDrawerItem(
                      context: context,
                      icon: Icons.delete,
                      title: "Delete Account",
                      primaryColor: primaryColor,
                      onTap: () {
                        Navigator.of(context).pop();
                        ShowDialogs.showAccountDeletionDialog(context);
                      },
                    ),
                    Spacer(), // pushes the bottom-aligned section
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: Colors.red.withValues(alpha: 0.3)),
                            ),
                            child: ListTile(
                              onTap: () {
                                Navigator.of(context).pop();
                                _showLogoutDialog(context);
                              },
                              leading: Icon(Icons.logout, color: Colors.red),
                              title: NormalText(
                                text: "Logout",
                                style: TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: .9,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          SvgPicture.asset(AppSvgs.poweredBy),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    ShowDialogs.alertDialog(
      context,
      alertWidget: LogoutDialog(),
    );
  }

  Widget _buildDrawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required Color primaryColor,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withValues(alpha: 0.05),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          icon,
          color: primaryColor,
        ),
        title: NormalText(
          text: title,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.9),
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: primaryColor.withValues(alpha: 0.7),
        ),
      ),
    );
  }
}

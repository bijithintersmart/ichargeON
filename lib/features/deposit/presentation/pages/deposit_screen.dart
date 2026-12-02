import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/domain/entities/user_role.dart';
import 'package:ichargeon/core/domain/services/user_role_manager.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/app_utils/extension.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/app_empty_state.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/error_screen.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/loading.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/features.dart';

class DepositScreen extends StatefulWidget {
  const DepositScreen({super.key});

  @override
  State<DepositScreen> createState() => _DepositScreenState();
}

class _DepositScreenState extends State<DepositScreen> {
  UserRole? userRole = UserRole.individual;

  @override
  void initState() {
    super.initState();
    getUserRole();
  }

  Future<void> getUserRole() async {
    userRole = UserRoleManager.instance.currentUserRole;
    AppLogger.logWarning("Role :$userRole");

    if (userRole == UserRole.corporate) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showCorporateUserDialog();
      });
    } else {
      context.read<DepositBloc>().add(DepositEvent.fetchDepositHistory());
    }

    // if (mounted) {
    //   setState(() {});
    // }
  }

  void _showCorporateUserDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return PopScope(
          canPop: false,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Row(
              children: [
                Icon(
                  Icons.business,
                  color: AppColors.secondary,
                  size: 28,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: NormalText(
                    text: "Corporate User Access",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                      fontFamily: AppStringsConstants.fontFamily,
                    ),
                  ),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const NormalText(
                  text:
                      "Joining fees management is not available for corporate users.",
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.greyShade.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColors.greyShade.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: Colors.white60,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: NormalText(
                          text:
                              "Corporate accounts do not require joining fees management.",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white60,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    GoRouter.of(context).go('/home');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.home),
                  label: const NormalText(
                    text: "Go to Home",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: AppStringsConstants.fontFamily,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> showDepositWithdrawalDialog(BuildContext context,
      double depositAmount, double outstandingAmount) async {
    try {
      ShowDialogs.alertDialog(context,
          alertWidget: DepositWithdrawalDialog(
            depositAmount: depositAmount,
            outstandingAmount: outstandingAmount,
          ));
    } catch (error) {
      AppLogger.logError(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show loading for corporate users while dialog is being shown
    if (userRole == UserRole.corporate) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              if (GoRouter.of(context).canPop()) {
                GoRouter.of(context).pop();
              }
            },
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          title: NormalText(
            text: 'Joining Fees',
            align: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        body: Center(
          child: AppLoaderWidget(),
        ),
      );
    }

    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            if (GoRouter.of(context).canPop()) {
              GoRouter.of(context).pop();
            }
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        title: NormalText(
          text: 'Joining Fees',
          align: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
      body: BlocBuilder<DepositBloc, DepositState>(
        builder: (context, state) {
          if (state.isLoading) {
            return AppLoaderWidget();
          }
          final data = state.data;
          if (data == null || state.error != null) {
            return ErrorScreen(
              onPressed: () {
                context
                    .read<DepositBloc>()
                    .add(DepositEvent.fetchDepositHistory());
              },
              message: state.error ??
                  "Opps Something went wrong can't load joining fees screen.",
            );
          }
          return RefreshIndicator.adaptive(
              onRefresh: () async {
                context
                    .read<DepositBloc>()
                    .add(DepositEvent.fetchDepositHistory());
                await Future.delayed(const Duration(milliseconds: 300));
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      elevation: 10,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColors.primary, AppColors.secondary],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.secondary.withValues(alpha: 0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const NormalText(
                                  text: "Fee Overview",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(
                                    Icons.account_balance_wallet,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            NormalText(
                              text:
                                  "${AppStringsConstants.rupees}${data.depositAmount}",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                fontFamily: AppStringsConstants.fontFamily,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const NormalText(
                              text: "Total Joining Fees",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const NormalText(
                                      text: "Outstanding Amount",
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    NormalText(
                                      text:
                                          "${AppStringsConstants.rupees}${data.outstandingAmount}",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                          .animate()
                          .fade(duration: 800.ms, curve: Curves.easeIn)
                          .slideY(
                            begin: 0.2,
                            end: 0,
                            curve: Curves.easeOutCubic,
                          ),
                    ),
                    const SizedBox(height: 30),
                    NormalText(
                      text: "Transaction History",
                      style: TextStyle(
                        letterSpacing: .8,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppStringsConstants.fontFamily,
                        color: AppColors.white,
                      ),
                    ).animate().fade(duration: 800.ms, curve: Curves.easeIn),
                    const SizedBox(height: 15),
                    Column(
                      children: [
                        if (data.transactions.isEmpty)
                          Center(
                              child: AppEmptyState(
                            disableHeight: true,
                          ))
                        else
                          ListView.separated(
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 15),
                            primary: false,
                            shrinkWrap: true,
                            itemCount: data.transactions.length,
                            itemBuilder: (_, i) {
                              final transaction = data.transactions[i];
                              return DepositTile(transaction: transaction, i: i)
                                  .animate()
                                  .fade(
                                      duration: 800.ms,
                                      delay: (i * 100).ms,
                                      curve: Curves.easeIn)
                                  .slideX(
                                      begin: -0.1,
                                      end: 0,
                                      curve: Curves.easeOutCubic);
                            },
                          ),
                        SizedBox(
                          height: context.screenHeight * .1,
                        )
                      ],
                    )
                  ],
                ),
              ));
        },
      ),
    );
  }
}

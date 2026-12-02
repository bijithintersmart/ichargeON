import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/delete_account_dialog.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/ongoing_dialog.dart';
import 'package:ichargeon/features/features.dart';
import 'package:ichargeon/features/package/presentation/dialog/package_return_dialog.dart';
import 'package:ichargeon/features/qr/presentation/widgets/battery_swap_dialog.dart';

class ShowDialogs {
  static bool isDialogShown = false;
  static Future<T?> alertDialog<T>(
    BuildContext context, {
    Widget? alertWidget,
    Widget? title,
    EdgeInsetsGeometry? titlePadding,
    TextStyle? titleTextStyle,
    Widget? content,
    EdgeInsetsGeometry? contentPadding,
    TextStyle? contentTextStyle,
    List<Widget>? actions,
    EdgeInsetsGeometry? actionsPadding,
    MainAxisAlignment? actionsAlignment,
    bool? barrierDismissible,
    Color? barrierColor,
    Color? backgroundColor,
  }) async {
    isDialogShown = true;
    return await showAdaptiveDialog(
        context: context,
        barrierColor: barrierColor,
        barrierDismissible: barrierDismissible ?? false,
        builder: (context) {
          return alertWidget ??
              AlertDialog.adaptive(
                title: title,
                backgroundColor: backgroundColor,
                titlePadding: titlePadding,
                titleTextStyle: titleTextStyle,
                content: content,
                contentPadding: contentPadding,
                contentTextStyle: contentTextStyle,
                actions: actions,
                actionsAlignment: actionsAlignment,
                actionsPadding: actionsPadding,
              );
        });
  }

  static void showOngoingOrderIssue(BuildContext context) {
    isDialogShown = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return OngoingDialog();
      },
    );
  }

  static void showPaymentSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const PaymentSuccessDialog();
      },
    );
  }

  static void showPaymentFailedDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const PaymentFailedDialog();
      },
    );
  }

  static void showPackageReturnDialog(
      {required BuildContext context,
      String? orderId,
      String? hoursUsed,
      String? totalCharges}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return;
            resetNavigationToHome();
            context
                .read<HomeBloc>()
                .add(const HomeEvent.initialize(preserveData: true));
            context.go(Routes.HOME);
          },
          child: OrderStatusDialog(
            orderNumber: orderId,
            status: 'RETURNED',
            totalCharges: totalCharges,
            hoursUsed: hoursUsed,
          ),
        );
      },
    );
  }

  static void showUpdateAvailableDialog(
    BuildContext context, {
    required String currentVersion,
    required String newVersion,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => UpdateAvailableDialog(
        currentVersion: currentVersion,
        newVersion: newVersion,
        newFeatures: [
          'Improved performance and stability',
          'Bug fixes and improvements',
        ],
        onSkip: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }

  static void showNotificationDialog({
    required BuildContext? context,
    required String title,
    required String message,
    String? orderId,
    double? amount,
    VoidCallback? onViewDetails,
    VoidCallback? onPayNow,
    VoidCallback? onRateService,
    VoidCallback? onClose,
  }) {
    isDialogShown = true;
    if (context == null) return;
    showDialog(
      context: context,
      builder: (_) => UserNotificationAlert(
        orderId: orderId,
        title: title,
        message: message,
      ),
    );
  }

  static void showSwipeableDialogStack(
      BuildContext context, List<Map<String, dynamic>> notifications) {
    isDialogShown = true;
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => PageView.builder(
        itemCount: notifications.length,
        controller: PageController(),
        itemBuilder: (context, index) {
          final title = notifications[index]['title'];
          final message = notifications[index]['message'];
          final orderId = notifications[index]['orderId'];
          return UserNotificationAlert(
            orderId: orderId,
            enableBack: true,
            title: title,
            message: message,
          );
        },
      ),
    );
  }

  static void showBatterySwapDialog(BuildContext context,
      {required bool isSwapAvailable,
      required int currentSwapCount,
      required int totalSwapCount,
      Function()? onSwapConfirmed,
      Function()? onSwapDeclined}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return BatterySwapDialog(
          isSwapAvailable: isSwapAvailable,
          currentSwapCount: currentSwapCount,
          totalSwapCount: totalSwapCount,
          onSwapConfirmed: onSwapConfirmed,
          onSwapDeclined: onSwapDeclined,
        );
      },
    );
  }

  static void showAccountDeletionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomAlertDialog(
          title: "Delete Account",
          message:
              "Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently lost.",
          icon: Icons.delete,
          onConfirm: () {
            Navigator.pop(context);
            AppLoader.easyLoader();
            context
                .read<AuthenticationBloc>()
                .add(AuthenticationEvent.deleteAccount());
          },
        );
      },
    );
  }
}

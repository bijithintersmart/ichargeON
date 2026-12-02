import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/extension.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/drawer_icon.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/core/utils/services/payment_services.dart';
import 'package:ichargeon/core/verification/user_verification.dart';
import 'package:ichargeon/features/features.dart';
import 'package:ichargeon/features/qr/data/models/qr_model.dart';

class HomeUserSetup extends StatefulWidget {
  final VerficationMethods? methods;
  final VoidCallback? onSuccess;
  final QRDataModel? qrData;
  final double? depositAmount;
  const HomeUserSetup({
    super.key,
    this.methods,
    this.onSuccess,
    this.qrData,
    this.depositAmount,
  });

  @override
  State<HomeUserSetup> createState() => _HomeUserSetupState();
}

class _HomeUserSetupState extends State<HomeUserSetup> {
  final paymentService = AppPaymentServices();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final methods = widget.methods;
      final kycEnable =
          methods?.kycEnabled ?? UserVerificationMethods.KYC_ENABLED;
      final depositEnable =
          methods?.depositEnabled ?? UserVerificationMethods.DEPOSIT_ENABLED;

      final authState = context.read<AuthenticationBloc>().state;

      final userModel = authState.maybeWhen(
        userData: (user) => user,
        orElse: () => null,
      );

      final isCorporateUser = userModel?.referelApplied == true;

      final effectiveDepositEnable = depositEnable && !isCorporateUser;

      if (!kycEnable && !effectiveDepositEnable) {
        _showVerificationDisabledDialog();
      }
    });
  }

  void _showVerificationDisabledDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            elevation: 0,
            backgroundColor: AppColors.primary,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    size: 48,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Verification Unavailable",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Verification methods are currently disabled.\n"
                    "You cannot complete verification at the moment.\n"
                    "Please try again later.",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        resetNavigationToHome();
                        context.go(Routes.HOME);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Go to Home",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showJoiningFeeInfoDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: AppColors.primary,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.info_outline,
                            color: AppColors.secondary, size: 24),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          "Joining Fee",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildInfoItem(
                    icon: Icons.check_circle_outline_rounded,
                    text:
                        "This is a one-time service charge for accessing the platform.",
                  ),
                  const SizedBox(height: 16),
                  _buildInfoItem(
                    icon: Icons.money_off_rounded,
                    text:
                        "Joining fees are non-refundable and cannot be withdrawn at any time.",
                  ),
                  const SizedBox(height: 16),
                  _buildInfoItem(
                    icon: Icons.bolt_rounded,
                    text:
                        "This fee ensures continuous service and power bank availability across all stations.",
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        "Got it",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoItem({required IconData icon, required String text}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.secondary.withOpacity(0.8), size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  void onSuccessCallBack() {
    if (!mounted) {
      return;
    }
    updateUserChoice("deposit");
    widget.onSuccess?.call();
  }

  Future<void> updateUserChoice(String choice) async {
    await GlobalLocalStorage()
        .setString(GlobalLocalStorageKeys.VERIFICATION_CHOICE, choice);
  }

  @override
  Widget build(BuildContext context) {
    final kycEnable =
        widget.methods?.kycEnabled ?? UserVerificationMethods.KYC_ENABLED;
    final depositEnable = widget.methods?.depositEnabled ??
        UserVerificationMethods.DEPOSIT_ENABLED;
    final authState = context.watch<AuthenticationBloc>().state;
    final userModel = authState.maybeWhen(
      userData: (user) => user,
      orElse: () => null,
    );
    final isCorporateUser =
        userModel?.referelApplied == true;
    final effectiveDepositEnable = depositEnable && !isCorporateUser;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) async {
        resetNavigationToHome();
        context.go(Routes.HOME);
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              resetNavigationToHome();
              context.go(Routes.HOME);
            },
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          centerTitle: true,
          title: NormalText(
            text: isCorporateUser ? 'Corporate Setup' : 'Joining Fees',
            align: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
          actions: const [DrawerIcon()],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          child: Column(
            children: [
              if (effectiveDepositEnable)
                RentalTile(
                  image: AppImages.deposit,
                  title: "First User Free",
                  subTitle: "Joining Fees ",
                  infoWidget: GestureDetector(
                    onTap: _showJoiningFeeInfoDialog,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Icon(
                        Icons.info_outline,
                        color: Colors.white70,
                        size: 18,
                      ),
                    ),
                  ),
                  bottomWidget: PrimaryButton.color(
                    onPressed: () {
                      context.read<DepositBloc>().add(
                            DepositEvent.createDepositOrder(
                              amount:
                                  widget.methods?.depositAmount.toDouble() ?? 0,
                              onSuccessCallback: onSuccessCallBack,
                            ),
                          );
                    },
                    minimumSize: Size(context.screenWidth * .24, 45),
                    backgroundColor: Colors.white,
                    child: NormalText(
                      text:
                          "Total Amount: ${AppStringsConstants.rupees}${widget.methods?.depositAmount ?? 500} ",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                        fontFamily: 'Golos Text',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              if (effectiveDepositEnable && kycEnable) OrDivider(),
              if (kycEnable)
                RentalTile(
                  onTap: () {
                    context.push(Routes.KYC);
                  },
                  image: AppImages.kyc,
                  title: "Identity Verification",
                  titleStyle: TextStyle(
                      color: Colors.white,
                      fontFamily: AppStringsConstants.fontFamily,
                      fontWeight: FontWeight.w500,
                      fontSize: 17,
                      letterSpacing: .9),
                  subTitleStyle: TextStyle(
                      color: Colors.white,
                      fontFamily: AppStringsConstants.fontFamily,
                      fontWeight: FontWeight.w400,
                      fontSize: 14),
                  subTitle: "Documents Required",
                  bottomWidget: Row(
                    children: [
                      Container(
                        width: 2,
                        height: 10,
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: AppColors.secondary,
                        ),
                      ),
                      NormalText(
                        text: "Upload ID",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontFamily: AppStringsConstants.fontFamily,
                          fontSize: 13,
                          color: AppColors.greyShade,
                        ),
                      ),
                      Container(
                        width: 2,
                        height: 10,
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: AppColors.secondary,
                        ),
                      ),
                      NormalText(
                        text: "Upload Selfie ",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontFamily: AppStringsConstants.fontFamily,
                          fontSize: 13,
                          color: AppColors.greyShade,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Divider(
              color: Colors.white54, // Adjust color as needed
              thickness: 1,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              "or",
              style: TextStyle(color: Colors.white54, fontSize: 16),
            ),
          ),
          Expanded(
            child: Divider(
              color: Colors.white54,
              thickness: 1,
            ),
          ),
        ],
      ),
    );
  }
}

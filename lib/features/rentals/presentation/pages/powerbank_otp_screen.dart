import 'package:flutter/material.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/app_message_dialog.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/features/features.dart';
import 'package:ichargeon/features/rentals/presentation/widgets/powerbank_otp_form.dart';
import 'package:sizer/sizer.dart';

class PowerbankOtpScreen extends StatefulWidget {
  const PowerbankOtpScreen({
    super.key,
    this.onGoingData,
    this.deviceId,
    this.deviceType,
    this.couponCode,
  });

  final String? couponCode;
  final String? deviceId;
  final String? deviceType;
  final OnGoingRental? onGoingData;

  @override
  State<PowerbankOtpScreen> createState() => _PowerbankOtpScreenState();
}

class _PowerbankOtpScreenState extends State<PowerbankOtpScreen> {
  String otp = '';
  TextEditingController otpController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool get isReturn => widget.onGoingData != null;

  // @override
  // void dispose() {
  //   // otpController.dispose();
  //   super.dispose();
  // }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 1.5.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isReturn ? Icons.assignment_return : Icons.battery_charging_full,
              color: AppColors.secondary,
              size: 28,
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NormalText(
                  text: isReturn ? "Return Powerbank" : "Take Powerbank",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: 3),
                NormalText(
                  text: isReturn
                      ? "Complete your return"
                      : "Complete payment & collect",
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRentalInfoCard() {
    final rental = widget.onGoingData!;
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.secondary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.secondary.withValues(alpha: 0.15),
                  AppColors.secondary.withValues(alpha: 0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.receipt_long,
                    color: AppColors.secondary,
                    size: 20,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      NormalText(
                        text: "Active Rental",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 2),
                      NormalText(
                        text: "Order ${generateOrderCode(rental.orderId)}",
                        style: TextStyle(
                          color: AppColors.grey.withValues(alpha: 0.8),
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: NormalText(
                    text: rental.status.toUpperCase(),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(14),
            child: Column(
              children: [
                _buildDetailRow(
                  icon: Icons.access_time_filled,
                  label: "Total Duration",
                  value: rental.timeUsed,
                  iconColor: Colors.blue,
                ),
                // SizedBox(height: 12),
                // _buildDetailRow(
                //   icon: Icons.calendar_today,
                //   label: "Started",
                //   value: _formatDate(rental.readable?.allowedTime ?? ""),
                //   iconColor: Colors.purple,
                // ),
                SizedBox(height: 12),
                if (rental.extraCharge > 0) ...[
                  _buildDetailRow(
                    icon: Icons.payments,
                    label: "Extra Charges",
                    value: "₹${rental.extraCharge}",
                    iconColor: Colors.green,
                    isHighlighted: true,
                  ),
                  Divider(
                    color: AppColors.cardBorder.withValues(alpha: 0.3),
                    height: 1,
                  ),
                  SizedBox(height: 12),
                ],
                Divider(
                  color: AppColors.cardBorder.withValues(alpha: 0.3),
                  height: 1,
                ),
                SizedBox(height: 12),
                _buildDetailRow(
                  icon: Icons.payments,
                  label: "Net Amount",
                  value: rental.package?.type == 'free'
                      ? "Free"
                      : "₹${rental.netAmount}",
                  iconColor: Colors.green,
                  isHighlighted: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    required Color iconColor,
    bool isHighlighted = false,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: 16,
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: NormalText(
            text: label,
            style: TextStyle(
              color: AppColors.grey.withValues(alpha: 0.9),
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        NormalText(
          text: value,
          style: TextStyle(
            color: isHighlighted ? AppColors.secondary : Colors.white,
            fontSize: isHighlighted ? 16 : 14,
            fontWeight: isHighlighted ? FontWeight.w700 : FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildReturnNotice() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.blue.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.info_outline,
              color: Colors.blue,
              size: 16,
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: NormalText(
              text: "Verify OTP to complete your return and finalize charges",
              style: TextStyle(
                color: Colors.blue.shade200,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtpSection() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.secondary.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.verified_user,
                  color: AppColors.secondary,
                  size: 20,
                ),
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NormalText(
                    text: "Verification Code",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2),
                  NormalText(
                    text: "We’ve sent an OTP to your mobile number.",
                    style: TextStyle(
                      color: AppColors.grey.withValues(alpha: 0.7),
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 2.h),
          PowerbankOtpForm(
            otpController: otpController,
            formKey: _formKey,
            deviceId: widget.deviceId ?? "",
            packageId: "${widget.onGoingData?.package?.packageId}",
            onChanged: (value) {
              setState(() {
                otp = value;
              });
            },
            onCompleted: (value) {
              if (_formKey.currentState?.validate() ?? false) {
                _handleOtpSubmit(value);
              }
            },
          ),
        ],
      ),
    );
  }

  void _handleOtpSubmit(String otpValue) {
    context.read<PackageBloc>().add(
          PackageEvent.verifyPackageOtp(
            otp: otpValue,
            deviceId: widget.deviceId,
            rentalId: "${widget.onGoingData?.orderId}",
            isPackageReturn: true,
            context: context,
            orderType: OrderType.returnOrder,
          ),
        );
  }

  void _showError(String msg) {
    if (!context.mounted) return;
    showDialog(
      context: context,
      builder: (ctx) => AppMessageDialog(
        icon: Icons.error_outline_rounded,
        title: "Couldn't complete return",
        message: msg,
        primaryLabel: "Try Again",
        onPrimary: () => Navigator.of(ctx).pop(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) async {
        context.read<PackageBloc>().add(PackageEvent.clearData(
              otpSent: null,
              otpError: null,
              otpVerified: null,
            ));
        context.read<QrBloc>().add(QrEvent.reset());
        context.go(Routes.HOME);
      },
      child: Scaffold(
        backgroundColor: Color(0xFF0F0F0F),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          // title: Text(
          //   "Order Status",
          //   style: Theme.of(context)
          //       .textTheme
          //       .bodyLarge
          //       ?.copyWith(fontWeight: FontWeight.bold),
          // ),
          leading: IconButton(
            onPressed: () {
              context.read<PackageBloc>().add(PackageEvent.clearData(
                    otpSent: null,
                    otpError: null,
                  ));
              context.read<QrBloc>().add(QrEvent.reset());
              context.go(Routes.HOME);
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 24,
            ),
          ),
        ),
        body: BlocListener<PackageBloc, PackageState>(
          listener: (context, state) {
            if (mounted) {
              if (state.otpVerified != null &&
                  state.otpVerified == true &&
                  isReturn) {
                AppLoader.dismiss();
                AppLogger.logInfo('Package returned successfully');
                resetNavigationToHome();
                context
                    .read<HomeBloc>()
                    .add(HomeEvent.initialize(preserveData: true));
                GoRouter.of(navigatorKey.currentContext ?? context)
                    .go(Routes.HOME);
              }
              if (state.returnError != null) {
                AppLoader.dismiss();
                AppLogger.logInfo('Package return error');
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _showError(state.returnError ?? "Something went wrong");
                });
              }
            }
          },
          child: SafeArea(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.fromLTRB(5.w, 0, 5.w, 2.h),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildHeader(),
                      SizedBox(height: 2.h),
                      if (isReturn) ...[
                        _buildRentalInfoCard(),
                        SizedBox(height: 2.h),
                        _buildReturnNotice(),
                        SizedBox(height: 2.h),
                      ],
                      _buildOtpSection(),
                      SizedBox(height: 2.h),
                      PrimaryButton(
                        onPressed: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            _handleOtpSubmit(otp);
                          }
                        },
                        child: NormalText(
                          text: isReturn ? "Confirm Return" : "Confirm & Pay",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: 2.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ).animate().fadeIn(duration: 350.ms),
    );
  }
}

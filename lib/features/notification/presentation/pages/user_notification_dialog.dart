import 'package:flutter/material.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/features/notification/domain/usecases/animation_manager.dart';
import 'package:ichargeon/features/notification/presentation/widgets/amount_button.dart';
import 'package:ichargeon/features/notification/presentation/widgets/message_section.dart';
import 'package:ichargeon/features/notification/presentation/widgets/notification_header.dart';
import 'package:ichargeon/features/notification/presentation/widgets/order_card.dart';

// final double? amount;
// final String? type;
// final DateTime? orderTime;
// final int? rentalHours;
// final String? powerBankModel;
// final String? locationName;
// final String? stationId;
// this.amount,
// this.type,
// this.orderTime,
// this.rentalHours,
// this.powerBankModel,
// this.locationName,
// this.stationId,
// final VoidCallback? onViewDetails;
// final VoidCallback? onPayNow;
// final VoidCallback? onClose;
// this.onViewDetails,
// this.onPayNow,
// this.onRateService,
// this.onClose,
class UserNotificationAlert extends StatefulWidget {
  final String? orderId;
  final String title;
  final String message;
  final bool? enableBack;
  const UserNotificationAlert({
    super.key,
    this.orderId,
    required this.title,
    required this.message,
    this.enableBack = false,
  });

  @override
  State<UserNotificationAlert> createState() => _UserNotificationAlertState();
}

class _UserNotificationAlertState extends State<UserNotificationAlert>
    with SingleTickerProviderStateMixin {
  late NotificationAnimationManager _animationManager;
  // late NotificationConfig _config;
  // late NotificationData _data;

  @override
  void initState() {
    super.initState();
    _animationManager = NotificationAnimationManager(this);
    // _config =
    //     NotificationConfigService.getConfigByType(widget.type, widget.amount);
    // _data = NotificationData(
    //   orderId: widget.orderId,
    //   amount: widget.amount,
    //   type: widget.type,
    //   orderTime: widget.orderTime,
    //   rentalHours: widget.rentalHours,
    //   powerBankModel: widget.powerBankModel,
    //   locationName: widget.locationName,
    //   stationId: widget.stationId,
    // );
    _animationManager.startAnimation();
  }

  @override
  void dispose() {
    _animationManager.dispose();
    super.dispose();
  }

  // VoidCallback? _getPrimaryAction(String? type) {
  //   switch (type) {
  //     case 'order_success':
  //       return widget.onViewDetails ?? () => Navigator.of(context).pop();
  //     case 'order_delayed':
  //       return widget.onPayNow ?? () => Navigator.of(context).pop();
  //     case 'order_returned':
  //       return widget.onRateService ?? () => Navigator.of(context).pop();
  //     default:
  //       return widget.onClose ?? () => Navigator.of(context).pop();
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      child: ScaleTransition(
        scale: _animationManager.scaleAnimation,
        child: Dialog(
          backgroundColor: const Color(0xFF1A1A1A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 16,
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  NotificationHeader(
                    title: widget.title,
                    fadeAnimation: _animationManager.fadeAnimation,
                  ),
                  const SizedBox(height: 24),
                  OrderIdCard(
                    orderId: generateOrderCode(widget.orderId),
                    fadeAnimation: _animationManager.fadeAnimation,
                  ),
                  MessageSection(
                    message: widget.message,
                    fadeAnimation: _animationManager.fadeAnimation,
                  ),
                  // OrderDetailsCard(
                  //   data: _data,
                  //   fadeAnimation: _animationManager.fadeAnimation,
                  // ),
                  // if (widget.amount != null &&
                  //     (widget.type == 'order_cancel' ||
                  //         widget.type == 'order_delayed'))
                  //   AmountInfoCard(
                  //     type: widget.type,
                  //     amount: widget.amount,
                  //     fadeAnimation: _animationManager.fadeAnimation,
                  //   ),
                  Container(
                    height: 1,
                    color: const Color(0xFF333333),
                    margin: const EdgeInsets.only(bottom: 2),
                  ),
                  ActionButtons(
                    type: 'order_returned',
                    // type: widget.type,
                    // onPrimaryAction:( _getPrimaryAction(widget.type)),
                    onClose: () => Navigator.of(context).pop(),
                    // Dismissing a notification must not reload Home.
                    onPrimaryAction: () => Navigator.of(context).pop(),
                    fadeAnimation: _animationManager.fadeAnimation,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:math' hide log;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/cost_card.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/spacing_widget.dart';
import 'package:ichargeon/core/utils/services/payment_services.dart';
import 'package:ichargeon/features/features.dart';

class HomeOngoingCard extends StatefulWidget {
  const HomeOngoingCard({super.key, this.onGoing});

  final OnGoingRental? onGoing;

  @override
  State<HomeOngoingCard> createState() => _HomeOngoingCardState();
}

class _HomeOngoingCardState extends State<HomeOngoingCard> {
  final paymentService = AppPaymentServices();
  late int seed;

  @override
  void initState() {
    seed = Random().nextInt(10);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.onGoing == null) {
      return SizedBox();
    }
    return Card(
      elevation: 5,
      color: AppColors.navTabColor,
      shape: RoundedRectangleBorder(
        side: BorderSide(width: 1.2, color: AppColors.darkShade),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          SizedBox(
            width: double.maxFinite,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  NormalText(
                    text: "Ongoing",
                    style: TextStyle(
                        color: AppColors.secondary,
                        fontSize: 13,
                        fontFamily: 'Golos Text',
                        fontWeight: FontWeight.w700,
                        letterSpacing: .8),
                  ),
                  NormalText(
                    text:
                        "Order ID: ${generateOrderCode(widget.onGoing?.orderId)}",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontFamily: 'Golos Text',
                      fontWeight: FontWeight.w500,
                      height: 1.60,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SpacingWidget(),
                      Wrap(spacing: 8, runSpacing: 10, children: [
                        if (widget.onGoing?.startTime != null)
                          iconText(
                            showDivider: false,
                            iconWidget: SvgPicture.asset(AppSvgs.calender),
                            title: DateFormat('dd/MM/yyyy')
                                .format(widget.onGoing!.startTime),
                          ),
                        iconText(
                          iconWidget: SvgPicture.asset(AppSvgs.clock),
                          title: "${widget.onGoing?.timeUsed}",
                        ),
                        iconText(
                          iconWidget: Icon(
                            Icons.battery_6_bar,
                            size: 16,
                          ),
                          title: "${widget.onGoing?.package?.type}",
                        ),
                        iconText(
                          iconWidget: Icon(
                            Icons.more_time,
                            size: 16,
                          ),
                          title: "${widget.onGoing?.readable?.allowedTime}",
                        ),
                      ]),
                      SpacingWidget(),
                      if (double.parse("${widget.onGoing?.extraHours ?? 0}") >
                          0)
                        Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: NormalText(
                            text: ((widget.onGoing?.package?.type ?? "") ==
                                    "free")
                                ? "Your free package has ended. An extra charge will apply to your next rental."
                                : "Your rental package has ended. An extra charges will apply to your next rental.",
                            style: TextStyle(
                              color: AppColors.secondary,
                              fontSize: 13,
                              fontFamily: 'Golos Text',
                              fontWeight: FontWeight.w500,
                              height: 1.5,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      CostCard(
                        onGoing: widget.onGoing!,
                      ),
                      PrimaryButton(
                          backgroundColor: AppColors.white,
                          minimumSize: Size(double.infinity, 50),
                          onPressed: () {
                            GoRouter.of(context).push(Routes.QR);
                          },
                          child: NormalText(
                            text: "Return",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontFamily: 'Golos Text',
                              fontWeight: FontWeight.w500,
                              height: 1.34,
                            ),
                          ))
                    ],
                  )
                ],
              ),
            ),
          ),
          StatusAnimation(
            onGoing: widget.onGoing,
          ),
        ],
      ),
    );
  }

  Widget iconText(
      {bool showDivider = true, Widget? iconWidget, required String title}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (showDivider)
          Container(
            margin: EdgeInsets.only(right: 8),
            width: 2,
            height: 10,
            decoration: ShapeDecoration(
              color: AppColors.secondary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            iconWidget ??
                Icon(
                  Icons.more_time,
                  size: 16,
                ),
            SizedBox(
              width: 7,
            ),
            NormalText(
              text: title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                letterSpacing: .7,
                fontFamily: 'Golos Text',
                fontWeight: FontWeight.w400,
                height: 1.64,
              ),
            ),
          ],
        )
      ],
    );
  }
}

class StatusAnimation extends StatefulWidget {
  final OnGoingRental? onGoing;
  const StatusAnimation({super.key, this.onGoing});

  @override
  State<StatusAnimation> createState() => _StatusAnimationState();
}

class _StatusAnimationState extends State<StatusAnimation> {
  late final int seed;

  @override
  void initState() {
    super.initState();
    seed = Random().nextInt(10);
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: AnimatedGradeientWidget(
        width: 120,
        seed: seed,
        text: widget.onGoing?.disputes != null ? "Mark Dispute" : "Ongoing",
        height: 35,
      ),
    );
  }
}

class HomeNotificationCard extends StatelessWidget {
  const HomeNotificationCard({super.key, this.notification});

  final Notifications? notification;

  @override
  Widget build(BuildContext context) {
    if (notification == null) {
      return SizedBox();
    }
    return Card(
      elevation: 5,
      color: AppColors.navTabColor,
      shape: RoundedRectangleBorder(
          side: BorderSide(width: 1.2, color: AppColors.darkShade),
          borderRadius: BorderRadius.circular(10)),
      child: SizedBox(
        width: double.maxFinite,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              NormalText(
                text: "Notifications",
                style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 13,
                    fontFamily: 'Golos Text',
                    fontWeight: FontWeight.w700,
                    letterSpacing: .8),
              ),
              NormalText(
                text: notification?.title ?? "title",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: 'Golos Text',
                  fontWeight: FontWeight.w500,
                  height: 1.60,
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: notification?.subTitle ??
                          "Your rental period has exceeded the selected package duration. Please pay the applicable overdue amount when returning the power bank to the vendor to complete your rental.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontFamily: 'Golos Text',
                        fontWeight: FontWeight.w400,
                        height: 1.53,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class HomeRentalCard extends StatefulWidget {
  const HomeRentalCard({super.key, this.onGoing});

  final OnGoingRental? onGoing;

  @override
  State<HomeRentalCard> createState() => _HomeRentalCardState();
}

class _HomeRentalCardState extends State<HomeRentalCard>
    with SingleTickerProviderStateMixin {
  late final _glow = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _glow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.onGoing == null) return const SizedBox();
    final green = AppColors.secondary;
    return AnimatedBuilder(
      animation: _glow,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_glow.value);
        return Container(
          height: 100,
          width: double.maxFinite,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppColors.navTabColor,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [green.withValues(alpha: .22), AppColors.navTabColor],
            ),
            border: Border.all(
                color: green.withValues(alpha: .30 + .70 * t), width: 1.4),
            boxShadow: [
              BoxShadow(
                color: green.withValues(alpha: .15 + .45 * t),
                blurRadius: 8 + 22 * t,
                spreadRadius: 1 + 4 * t,
              ),
            ],
          ),
          child: child,
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _glow,
              builder: (_, __) => Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: green,
                  boxShadow: [
                    BoxShadow(
                      color: green.withValues(alpha: .4 + .6 * _glow.value),
                      blurRadius: 4 + 10 * _glow.value,
                      spreadRadius: 1 + 2 * _glow.value,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NormalText(
                    text: "Active Rental",
                    style: TextStyle(
                        color: green,
                        fontSize: 13,
                        fontFamily: 'Golos Text',
                        fontWeight: FontWeight.w700,
                        letterSpacing: .8),
                  ),
                  const NormalText(
                    text: "RENT IN PROGRESS",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontFamily: 'Golos Text',
                      fontWeight: FontWeight.w500,
                      height: 1.60,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

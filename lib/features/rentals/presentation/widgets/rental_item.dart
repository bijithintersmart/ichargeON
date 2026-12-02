import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/spacing_widget.dart';
import 'package:ichargeon/features/features.dart';

class RentalItemWidget extends StatelessWidget {
  final RentalModel rentalData;
  const RentalItemWidget({
    super.key,
    required this.rentalData,
  });

  String convertHours(int totalHours) {
    const hoursInDay = 24;
    const daysInWeek = 7;
    const daysInMonth = 30;
    int months = totalHours ~/ (hoursInDay * daysInMonth);
    int remainingHours = totalHours % (hoursInDay * daysInMonth);
    int weeks = remainingHours ~/ (hoursInDay * daysInWeek);
    remainingHours %= (hoursInDay * daysInWeek);
    int days = remainingHours ~/ hoursInDay;
    int hours = remainingHours % hoursInDay;

    if (months > 0) {
      return '$months month${months == 1 ? '' : 's'}';
    } else if (weeks > 0) {
      return '$weeks week${weeks == 1 ? '' : 's'}';
    } else if (days > 0) {
      return '$days day${days == 1 ? '' : 's'}';
    } else {
      return '$hours hour${hours == 1 ? '' : 's'}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: AppColors.navTabColor,
      shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 1.2,
            color: AppColors.darkShade,
          ),
          borderRadius: BorderRadius.circular(20)),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Image.asset(
                        AppImages.rental,
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    Expanded(
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                              right: MediaQuery.sizeOf(context).width * 0.18),
                          child: NormalText(
                            text:
                                'Order ID: ${generateOrderCode(rentalData.id)}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontFamily: 'Golos Text',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        NormalText(
                          text: 'Date: ${formatDateTime(rentalData.startTime)}',
                          style: TextStyle(
                            color: Colors.white
                                .withValues(alpha: 0.6000000238418579),
                            fontSize: 13,
                            fontFamily: 'Golos Text',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        if (rentalData.extraHour > 0)
                          NormalText(
                            text: 'Delayed: ${rentalData.extraHour} Hours',
                            style: TextStyle(
                              color: Colors.white
                                  .withValues(alpha: 0.6000000238418579),
                              fontSize: 13,
                              fontFamily: 'Golos Text',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        SpacingWidget(),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[850]!,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          padding: EdgeInsets.all(10),
                          child: Column(
                            children: [
                              if (rentalData.extraCharge > 0)
                                buildPriceWidget(
                                  'Extra cost',
                                  "₹${rentalData.extraCharge}",
                                ),
                              buildPriceWidget(
                                'Net Amount',
                                double.parse(rentalData.netAmount) > 0
                                    ? "₹${rentalData.netAmount}"
                                    : "Free",
                              ),
                            ],
                          ),
                        )
                      ],
                    ))
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  padding: EdgeInsets.all(5),
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                      color:
                          Colors.white.withValues(alpha: 0.10000000149011612),
                      borderRadius: BorderRadius.circular(10)),
                  child: rentalData.dispute == null &&
                          rentalData.status.toLowerCase() == 'ongoing'
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                                child: NormalText(
                              text: 'Time used: ${rentalData.totalTime}',
                              align: TextAlign.start,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontFamily: 'Golos Text',
                                fontWeight: FontWeight.w400,
                              ),
                            )),
                            SpacingWidget(
                              width: 10,
                              height: null,
                            ),
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  MarkDisputeBottomSheet.show(
                                    context,
                                    onSave: (value) {
                                      context.read<RentalBloc>().add(
                                            RentalEvent.addRentalDispute(
                                              rentalId: "${rentalData.id}",
                                              reason: value,
                                            ),
                                          );
                                    },
                                  );
                                },
                                child: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: ShapeDecoration(
                                      color: Colors.black,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        NormalText(
                                          text: 'Mark Dispute',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontFamily: 'Golos Text',
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          size: 15,
                                        )
                                      ],
                                    )),
                              ),
                            )
                          ],
                        )
                      : Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: NormalText(
                            text: 'Time used: ${rentalData.totalTime}',
                            align: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontFamily: 'Golos Text',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                )
              ],
            ),
          ),
          RepaintBoundary(
            child: Align(
              alignment: Alignment.topRight,
              child: AnimatedGradeientWidget(
                width: OrderStatusExtension.fromString(rentalData.status) ==
                            OrderStatus.paymentPending &&
                        rentalData.dispute == null
                    ? 150
                    : 100,
                text: rentalData.dispute != null
                    ? "Mark Dispute"
                    : (OrderStatusExtension.fromString(rentalData.status) ==
                            OrderStatus.unknown
                        ? rentalData.status
                        : OrderStatusExtension.fromString(rentalData.status)
                            .name),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
                seed: Random().nextInt(45),
                height: 40,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildPriceWidget(String title, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              price,
              textAlign: TextAlign.end,
              maxLines: 1,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

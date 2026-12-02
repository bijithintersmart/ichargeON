import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/cached_image_widget.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/services/payment_services.dart';
import 'package:ichargeon/features/features.dart';

class PackageItem extends StatefulWidget {
  const PackageItem({
    super.key,
    this.pendingAmount,
    required this.deviceId,
    this.code,
    required this.deviceType,
    required this.package,
  });

  final String? code;
  final String deviceId;
  final String deviceType;
  final PackageModel package;
  final double? pendingAmount;

  @override
  State<PackageItem> createState() => _PackageItemState();
}

class _PackageItemState extends State<PackageItem> {
  final paymentService = AppPaymentServices();

  late Color _vibrantColor;

  @override
  void dispose() {
    paymentService.clearPayment();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _vibrantColor = _generateVibrantColor();
  }

  void showTrialOfferDialog(BuildContext context) {
    ShowDialogs.alertDialog(
      context,
      alertWidget: TrialOfferDialog(
        hour: widget.package.duration,
        onGetStarted: () {
          context.read<PackageBloc>().add(
                PackageEvent.rentFreePackage(
                  deviceId: widget.deviceId,
                  packageId: "${widget.package.id}",
                  context: context,
                  duration: "${widget.package.duration}",
                ),
              );
          AppLoader.easyLoader();
        },
      ),
    );
  }

  Color _generateVibrantColor() {
    final random = Random();
    return HSLColor.fromAHSL(
      1.0,
      random.nextDouble() * 360,
      0.9,
      0.6,
    ).toColor();
  }

  // Future<void> _handleHourlyPackage(
  //     BuildContext context, double outstanding) async {
  //   final bloc = context.read<PackageBloc>();

  //   final selectedHours = await PowerHoursDialog.show(
  //     context,
  //     initialHours: 1,
  //     basePrice: double.parse(widget.package.price),
  //   );
  //   if (selectedHours == null || !context.mounted) return;
  //   final price = double.parse(widget.package.price);
  //   final amount = convertToAmount((price * selectedHours) + outstanding);
  //   bloc.add(PackageEvent.updateSelectedPackage(
  //     code: widget.code,
  //     packageId: "${widget.package.id}",
  //     selectedHours: selectedHours,
  //     isPackageisFree: false,
  //     deviceType: widget.deviceType,
  //     amount: "$amount",
  //     deviceId: widget.deviceId,
  //   ));
  //   bloc.add(PackageEvent.rentPackage(context: context));
  // }

  void _handleFreePackage(BuildContext context) {
    final bloc = context.read<PackageBloc>();

    bloc.add(PackageEvent.updateSelectedPackage(
      code: widget.code,
      packageId: "${widget.package.id}",
      amount: "0",
      isPackageisFree: true,
      deviceType: widget.deviceType,
      deviceId: widget.deviceId,
    ));

    showTrialOfferDialog(context);
  }

  void _handleNormalPackage(BuildContext context, double outstanding) {
    final bloc = context.read<PackageBloc>();
    final amount = convertToAmount(
      "${double.parse(widget.package.price) + outstanding}",
    );
    bloc.add(PackageEvent.updateSelectedPackage(
      code: widget.code,
      packageId: "${widget.package.id}",
      isPackageisFree: false,
      deviceType: widget.deviceType,
      amount: "$amount",
      deviceId: widget.deviceId,
    ));

    bloc.add(PackageEvent.rentPackage(context: context));
  }


  String getDurationName(String type){
    switch(type){
      case "hourly":
        return "Hour";
      case "weekly":
        return "Days";
      case "monthly":
        return "Days";
      default:
        return "Hour";
    }
  }
  Widget _buildCardBody() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.cardShade,
        border: Border.all(color: AppColors.cardBorder, width: .9),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CachedImageWidget(
            height: 110,
            width: double.maxFinite,
            fit: BoxFit.contain,
            imageUrl: ApiConfig.IMAGE_URL + widget.package.image,
            imageBuilder: (_, imageProvider) => Container(
              height: 110,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: _vibrantColor,
                image: DecorationImage(
                  scale: 1.4,
                  fit: BoxFit.cover,
                  image: imageProvider,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          NormalText(
            text: widget.package.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontFamily: AppStringsConstants.fontFamily,
              fontWeight: FontWeight.w400,
              height: 1.33,
            ),
          ),
          const SizedBox(height: 5),
          NormalText(
            text: widget.package.type.toLowerCase() =="free"
                ? "Free for ${widget.package.duration} hour":widget.package.type.toLowerCase() =="daily"
                ? "₹${widget.package.price} for 1 day"
                : "₹${widget.package.price} for ${widget.package.duration} ${getDurationName(widget.package.type)}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontFamily: AppStringsConstants.fontFamily,
              fontWeight: FontWeight.w500,
              height: 1.50,
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildSwapBadge() {
  //   return Align(
  //     alignment: Alignment.topLeft,
  //     child: Container(
  //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
  //       decoration: const BoxDecoration(
  //         color: Colors.white,
  //         borderRadius: BorderRadius.only(
  //           topLeft: Radius.circular(10),
  //           bottomRight: Radius.circular(10),
  //         ),
  //       ),
  //       child: NormalText(
  //         text: widget.package.type == PackageType.monthly
  //             ? "Unlimited swap"
  //             : "${widget.package.swap} swap",
  //         style: TextStyle(
  //           color: AppColors.black,
  //           fontFamily: AppStringsConstants.fontFamily,
  //           fontWeight: FontWeight.w500,
  //           fontSize: 14,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final outstanding = widget.pendingAmount ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NormalText(
          text: widget.package.name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontFamily: AppStringsConstants.fontFamily,
            fontWeight: FontWeight.w500,
            height: 1.33,
          ),
        ),
        const SizedBox(height: 5),
        NormalText(
          text: widget.package.description,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.5),
            fontSize: 12,
            fontFamily: AppStringsConstants.fontFamily,
            fontWeight: FontWeight.w400,
            height: 1.33,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () {
            switch (widget.package.type.toLowerCase()) {
              case "hourly":
                _handleNormalPackage(context, outstanding);
                break;
              case 'free':
                _handleFreePackage(context);
                break;
              default:
                _handleNormalPackage(context, outstanding);
            }
          },
          child: Stack(
            children: [
              _buildCardBody(),
              // _buildSwapBadge(),
            ],
          ),
        ),
      ],
    );
  }
}

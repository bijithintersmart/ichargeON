// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';

import 'package:ichargeon/core/utils/common_widgets.dart/app_empty_state.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/error_screen.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/loading.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/package/data/models/package_model.dart';
import 'package:ichargeon/features/package/presentation/bloc/package_bloc.dart';
import 'package:ichargeon/features/package/presentation/widgets/package_list_item.dart';

class PackageListingScreen extends StatefulWidget {
  const PackageListingScreen({
    super.key,
    required this.deviceId,
    required this.deviceType,
    this.code,
    this.pendingAmount,
  });

  final String deviceId;
  final String deviceType;
  final String? code;
  final double? pendingAmount;

  @override
  State<PackageListingScreen> createState() => _PackageListingScreenState();
}

class _PackageListingScreenState extends State<PackageListingScreen> {
  bool isDialogOpen = false;

  late final PackageBloc _packageBloc;

  @override
  void dispose() {
    _packageBloc.add(PackageEvent.clearData());
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    log("deviceid :${widget.deviceId}");
    _packageBloc = context.read<PackageBloc>();
    _packageBloc.add(PackageEvent.getPackageList());
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if ((widget.pendingAmount ?? 0) > 0) {
        showExtraChargesDialog(
          context,
          extraCharges: widget.pendingAmount ?? 0,
        );
      }
    });
  }

  Future<void> showExtraChargesDialog(
    BuildContext context, {
    required double extraCharges,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
                color: Colors.white.withValues(alpha: 0.1), width: 1),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon + Title
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.add_circle_outline_rounded,
                      color: AppColors.secondary,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      "Extra Amount Added",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                "We found a pending payment of ₹${extraCharges.toStringAsFixed(2)} from your previous order.\n\n"
                "This amount will be added to the package you select, and it will be included in the total charges you need to pay.",
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14.5,
                  height: 1.55,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Okay",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPackageList(
      BuildContext context, List<PackageModel> packageList) {
    if (packageList.isEmpty) {
      return const AppEmptyState();
    }

    return CustomScrollView(
      primary: true,
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          sliver: SliverList.separated(
            itemBuilder: (context, i) {
              var package = packageList[i];
              return PackageItem(
                deviceType: widget.deviceType,
                pendingAmount: widget.pendingAmount,
                code: widget.code,
                deviceId: widget.deviceId,
                package: package,
              )
                  .animate(delay: Duration(milliseconds: 50 * i))
                  .fadeIn(duration: 800.ms);
            },
            separatorBuilder: (_, __) => const SizedBox(
              height: 20,
            ),
            itemCount: packageList.length,
          ),
        ),
        const SliverToBoxAdapter(
          child: SizedBox(
            height: 100,
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PackageBloc, PackageState>(
      buildWhen: (previous, current) =>
          previous.shouldPreventBackNavigation !=
              current.shouldPreventBackNavigation ||
          previous.isLoading != current.isLoading ||
          previous.error != current.error ||
          previous.packageList != current.packageList ||
          previous.otpSent != current.otpSent,
      builder: (context, state) {
        bool shouldPreventBack = state.shouldPreventBackNavigation;
        return PopScope(
          canPop: !shouldPreventBack,
          onPopInvokedWithResult: (isPop, value) async {
            // if (shouldPreventBack) {
            //   showToast("Can't go back while processing your order request");
            // } else {
            resetNavigationToHome();
            context.go(Routes.HOME);
            // }
          },
          child: SafeArea(
            child: Scaffold(
              extendBody: true,
              appBar: AppBar(
                leading: IconButton(
                  onPressed: shouldPreventBack
                      ? null
                      : () {
                          // Navigate to home instead of back to QR screen
                          resetNavigationToHome();
                          context.go(Routes.HOME);
                        },
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),
                ),
                centerTitle: true,
                title: const NormalText(
                  text: 'Package Listing',
                  align: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              body: RefreshIndicator(
                onRefresh: () {
                  context
                      .read<PackageBloc>()
                      .add(PackageEvent.getPackageList());
                  return Future.value();
                },
                child: BlocConsumer<PackageBloc, PackageState>(
                  listenWhen: (previous, current) =>
                      previous.otpSent != current.otpSent ||
                      previous.selectedDeviceId != current.selectedDeviceId ||
                      previous.selectedPackageId != current.selectedPackageId ||
                      previous.selectedPackageAmount !=
                          current.selectedPackageAmount ||
                      previous.isSelectedPackageFree !=
                          current.isSelectedPackageFree,
                  listener: (context, state) {
                    // if (state.otpSent != null && state.otpSent!) {
                    // _showOtpVerificationDialog(
                    //     context,
                    //     state.selectedDeviceId!,
                    //     state.selectedPackageId!,
                    //     state.selectedPackageAmount ?? "",
                    //     isFree: state.isSelectedPackageFree);
                    // } else {
                    //   isDialogOpen = false;
                    // }
                  },
                  buildWhen: (previous, current) =>
                      previous.isLoading != current.isLoading ||
                      previous.error != current.error ||
                      previous.packageList != current.packageList,
                  builder: (context, state) {
                    if (state.isLoading) {
                      return const AppLoaderWidget();
                    } else if (state.error != null) {
                      return ErrorScreen(
                        onPressed: () {
                          context
                              .read<PackageBloc>()
                              .add(PackageEvent.getPackageList());
                        },
                        message: state.error ?? "Something went wrong",
                      );
                    }
                    return _buildPackageList(context, state.packageList);
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// lib/features/home/presentation/widgets/home_content_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/custom_icons_icons.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/app_utils/extension.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/cached_image_widget.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/features/features.dart';
import 'package:ichargeon/features/home/presentation/widgets/home_content_error.dart';
import 'package:ichargeon/features/qr/data/models/qr_model.dart';

class HomeContentWidget extends StatefulWidget {
  final ScrollController? scrollController;
  final HomeData? homeData;
  final String? welcomeMessage;

  const HomeContentWidget({
    super.key,
    this.scrollController,
    required this.homeData,
    this.welcomeMessage,
  });

  @override
  State<HomeContentWidget> createState() => _HomeContentWidgetState();
}

class _HomeContentWidgetState extends State<HomeContentWidget> {
  final pointValue = .063;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        final homeData = state.homeData;

        return Container(
          height: homeData?.onGoingRental == null ? context.screenHeight : null,
          alignment: Alignment.topCenter,
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
            color: AppColors.cardShade,
          ),
          child: state.error != null
              ? const HomeContentError()
              : homeData == null
                  ? const SizedBox.shrink()
                  : ListView(
                      padding: EdgeInsets.zero,
                      controller: widget.scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        _buildContent(context, homeData),
                      ],
                    ),
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, HomeData homeData) {
    return Column(
      children: [
        const SearchFieldWidget(heroTag: 'content_search'),
        const SizedBox(height: 10),
        ListTile(
          leading: Container(
            clipBehavior: Clip.hardEdge,
            decoration:
                const BoxDecoration(shape: BoxShape.circle, color: Colors.grey),
            child: CachedImageWidget(
              width: 65,
              height: 65,
              fit: BoxFit.cover,
              imageUrl:
                  ApiConfig.IMAGE_URL + (homeData.userStatus?.avatar ?? ""),
              errorWidget: (p0, p1, p2) => Container(
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withValues(alpha: .8)),
                alignment: Alignment.center,
                padding: const EdgeInsets.all(5),
                child:
                    const Icon(CustomIcons.person_outline, color: Colors.white),
              ),
            ),
          ),
          title: NormalText(
            text: homeData.userStatus?.name ?? "Guest User",
            style: Theme.of(context)
                .textTheme
                .bodyLarge!
                .copyWith(fontWeight: FontWeight.bold, letterSpacing: .9),
          ),
          subtitle: NormalText(
            text: widget.welcomeMessage ?? "Welcome back",
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: AppColors.grey, letterSpacing: .9),
          ),
        ),
        const SizedBox(height: 15),
        if (homeData.onGoingRental == null)
          IgnorePointer(
            ignoring: context.read<HomeBloc>().state.isLoading,
            child: PrimaryButton(
              minimumSize: Size(context.screenWidth - 70, 50),
              backgroundColor: Colors.white,
              onPressed: () {
                final onGoing = homeData.onGoingRental;
                if (onGoing != null) {
                  ShowDialogs.showOngoingOrderIssue(context);
                  return;
                } else {
                  final packageId = onGoing?.package?.packageId;
                  final routeName = Routes.PACKAGE_LISTING;
                  final amount = double.tryParse(
                      homeData.userStatus?.outstandingAmount ?? "");
                  final qrData = QRDataModel(
                    packageId: "${packageId ?? -1}",
                    routeName: routeName,
                    previousIndex: 0,
                    previousRoute: Routes.HOME,
                    outstandingAmount: amount,
                  );
                  GoRouter.of(context).push(Routes.QR, extra: qrData);
                }
              },
              child: NormalText(
                text: "Rent Now",
                style: const TextStyle(
                  fontFamily: AppStringsConstants.fontFamily,
                  color: Colors.black,
                  fontSize: 16,
                  letterSpacing: .9,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        const SizedBox(height: 20),
        if (homeData.onGoingRental != null) ...[
          HomeRentalCard(
            onGoing: homeData.onGoingRental,
          ),
          const SizedBox(height: 20),
        ],
        if (homeData.notifications != null) ...[
          HomeNotificationCard(notification: homeData.notifications),
          const SizedBox(height: 20),
        ],
        if (homeData.onGoingRental != null) ...[
          IgnorePointer(
            ignoring: context.read<HomeBloc>().state.isLoading,
            child: HomeOngoingCard(onGoing: homeData.onGoingRental),
          ),
          const SizedBox(height: 20),
        ],
        if (homeData.steps.isEmpty)
          SizedBox(height: context.screenHeight * pointValue),
        if (homeData.steps.isNotEmpty) ...[
          Align(
            alignment: Alignment.centerLeft,
            child: NormalText(
              text: "How it Works",
              align: TextAlign.start,
              style: const TextStyle(
                  fontFamily: AppStringsConstants.fontFamily,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: .8),
            ),
          ),
          const SizedBox(height: 15),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: homeData.steps.length,
            itemBuilder: (_, i) {
              final step = homeData.steps[i];
              return HomeWorkItems(
                imageWidget: CachedImageWidget(
                    fit: BoxFit.cover,
                    width: 100,
                    height: 100,
                    imageUrl: step.image),
                image: ApiConfig.IMAGE_URL + step.image,
                step: step.title,
                desc: step.description,
              );
            },
          ),
        ],
        SizedBox(height: context.screenHeight * pointValue),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/spacing_widget.dart';
import 'package:ichargeon/features/home/data/models/home/home_model.dart';
import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';
import 'package:map_launcher/map_launcher.dart';

class BatteryInfoWidget extends StatelessWidget {
  final HomeData? homeData;
  const BatteryInfoWidget({
    super.key,
    required this.homeData,
  });

  String normalizeAddress(String input) {
    if (input.isEmpty) return input;

    String cleaned = input
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAll(RegExp(r'\s*,\s*'), ', ')
        .replaceAll(RegExp(r'\s*:\s*'), ': ')
        .trim();

    return cleaned;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              alignment: Alignment.bottomCenter,
              children: <Widget>[
                ...previousChildren,
                if (currentChild != null) currentChild,
              ],
            );
          },
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.0, 0.2),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: state.deviceInfo != null
              ? Dismissible(
                  key: ValueKey(state.deviceInfo?.id),
                  onDismissed: (direction) {
                    Future.delayed(Duration.zero, () {
                      if (context.mounted) {
                        final homeBloc = context.read<HomeBloc>();
                        if (homeBloc.state.deviceInfo != null) {
                          homeBloc.add(HomeEvent.updateBatteryInfo(null));
                        }
                      }
                    });
                  },
                  direction: DismissDirection.down,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 20),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.darkShade,
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: NormalText(
                                text: state.deviceInfo?.deviceName ??
                                    "Battery ${state.deviceInfo?.id ?? ""}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      fontSize: 18,
                                      color: Colors.white,
                                      fontFamily: 'Golos Text',
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                if (context.mounted) {
                                  final homeBloc = context.read<HomeBloc>();
                                  if (homeBloc.state.deviceInfo != null) {
                                    homeBloc
                                        .add(HomeEvent.updateBatteryInfo(null));
                                  }
                                }
                              },
                              icon: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                        SpacingWidget(height: 5),
                        NormalText(
                          text: normalizeAddress(
                              state.deviceInfo?.location?.address ?? "Address"),
                          maxLine: 4,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: 14.8,
                                    color: Colors.white,
                                    fontFamily: 'Golos Text',
                                    fontWeight: FontWeight.w400,
                                  ),
                          lineHeight: 1.4,
                        ),
                        SpacingWidget(height: 5),
                        Wrap(
                          spacing: 10,
                          children: [
                            InfoChip(
                                text:
                                    "${state.deviceInfo?.batteries ?? 0} Batteries"),
                            InfoChip(
                                text: "${state.deviceInfo?.slots ?? 0} Slots"),
                            InfoChip(
                                text:
                                    "${state.deviceInfo?.location?.startTime} - ${state.deviceInfo?.location?.endTime}")
                          ],
                        ),
                        SpacingWidget(height: 10),
                        PrimaryButton.color(
                          minimumSize: const Size(double.maxFinite, 35),
                          backgroundColor: AppColors.secondary,
                          onPressed: () {
                            // Safe parsing of coordinates
                            double? latitude, longitude;
                            try {
                              latitude = double.tryParse(
                                  state.deviceInfo!.location?.latitude ?? "0");
                              longitude = double.tryParse(
                                  state.deviceInfo!.location?.longitude ?? "0");
                            } catch (e) {
                              // Handle parsing error
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        'Unable to parse location coordinates')),
                              );
                              return;
                            }

                            if (latitude != null && longitude != null) {
                              MapLauncher.showDirections(
                                mapType: MapType.google,
                                destination: Coords(latitude, longitude),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                        Text('Invalid location coordinates')),
                              );
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              NormalText(
                                text: "Lets go",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      color: Colors.black,
                                      fontFamily: 'Golos Text',
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.black,
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        );
      },
    );
  }
}

class InfoChip extends StatelessWidget {
  final String text;
  const InfoChip({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      elevation: 2,
      color: WidgetStatePropertyAll(
        AppColors.navTabColor,
      ),
      side: BorderSide.none,
      padding: const EdgeInsets.all(5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
      label: NormalText(
        text: text,
        fontSize: 10.4,
        color: Colors.white,
        weight: FontWeight.w400,
      ),
    );
  }
}

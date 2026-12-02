import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/features/splash/data/model/on_boarding_model.dart';
import 'package:ichargeon/features/splash/presentation/widgets/on_boarding_card.dart';
import 'package:onboarding_animation/onboarding_animation.dart';

class OnBoardingScreen extends StatelessWidget {
   OnBoardingScreen({super.key});

  final PageController pageController = PageController();

  final ValueNotifier<int> pageIndexNotifier = ValueNotifier(0);

  final List<OnboardingScreenData> onBoardData = [
    OnboardingScreenData(
      title: "Battery \nDrained?",
      subTitle: "Low battery? No Worries!",
      imagePath: AppSvgs.onBoarding1,
    ),
    OnboardingScreenData(
      title: "Find a Nearby \nichargeON",
      subTitle: "Locate the nearest ichargeON device",
      imagePath: AppSvgs.onBoarding2,
    ),
    OnboardingScreenData(
      title: "Grab.Charge. \nReturn",
      subTitle:
          "Pick up a power bank, charge anywhere & return it at any station!",
      imagePath: AppSvgs.onBoarding3,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Column(
            children: [
              const SizedBox(height: 15),
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () => context.go(Routes.LOGIN),
                  child: NormalText(
                    text: "Skip",
                    style: TextStyle(
                      color: AppColors.grey,
                      fontSize: 17,
                      letterSpacing: .7,
                      fontFamily: AppStringsConstants.fontFamily,
                    ),
                  ),
                ),
              ),
              Expanded(
                  child: PageView.builder(
                controller: pageController,
                itemCount: onBoardData.length,
                physics: const ClampingScrollPhysics(),
                onPageChanged: (i) => pageIndexNotifier.value = i,
                itemBuilder: (context, index) {
                  return AnimatedBuilder(
                    animation: pageController,
                    builder: (context, child) {
                      double value = 0;

                      if (pageController.position.haveDimensions) {
                        value = pageController.page! - index;
                        value = (value * 0.5);
                      }
                      return Transform(
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.001)
                          ..rotateY(value),
                        alignment: Alignment.center,
                        child: child,
                      );
                    },
                    child: OnboardingPage(data: onBoardData[index]),
                  );
                },
              )),
              ValueListenableBuilder<int>(
                valueListenable: pageIndexNotifier,
                builder: (context, index, _) {
                  final isLast = index == onBoardData.length - 1;
                  return PrimaryButton(
                    minimumSize: const Size(double.infinity, 50),
                    onPressed: () {
                      if (!isLast) {
                        pageController.animateToPage(
                          index + 1,
                          duration: const Duration(milliseconds: 450),
                          curve: Curves.easeOutCubic,
                        );
                      } else {
                        context.go(Routes.LOGIN);
                      }
                    },
                    child: NormalText(
                      text: isLast ? "Stay Powered" : "Next",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                        fontFamily: AppStringsConstants.fontFamily,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              SmoothPageIndicator(
                controller: pageController,
                count: onBoardData.length,
                effect: WormEffect(
                  dotHeight: 7,
                  dotWidth: 7,
                  activeDotColor: AppColors.secondary,
                  type: WormType.thinUnderground,
                ),
              ),
              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }
}

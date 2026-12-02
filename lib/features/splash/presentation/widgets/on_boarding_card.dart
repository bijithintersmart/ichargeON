import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ichargeon/features/splash/data/model/on_boarding_model.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingScreenData data;

  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Text(
          data.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 40,
            fontWeight: FontWeight.w500,
            height: 1.25,
          ),
        ),
        const SizedBox(height: 25),
        Text(
          data.subTitle,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 30),
        Expanded(
          child: Center(
            child: RepaintBoundary(
              child: SvgPicture.asset(
                data.imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const SizedBox(height: 25),
      ],
    );
  }
}

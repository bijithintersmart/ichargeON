import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';

import '../bloc/home_bloc.dart';

class HomeContentError extends StatelessWidget {
  const HomeContentError({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 40,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline_rounded,
            color: Colors.red,
            size: 50,
          ),
          SizedBox(height: 16),
          Text(
            "An unexpected error occurred. Please restart the app or try again.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontFamily: AppStringsConstants.fontFamily,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "We're having trouble loading the home screen at the moment. Please check your internet connection or try again shortly.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white70,
              letterSpacing: 0.5,
              fontFamily: AppStringsConstants.fontFamily,
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              context
                  .read<HomeBloc>()
                  .add(const HomeEvent.getCurrentLocation());
            },
            child: NormalText(
              text: "Try Again",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: .8,
                fontFamily: AppStringsConstants.fontFamily,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

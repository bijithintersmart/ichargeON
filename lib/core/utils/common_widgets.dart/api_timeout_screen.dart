import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:lottie/lottie.dart';

class ApiTimeoutErrorScreen extends StatelessWidget {
  const ApiTimeoutErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) {
        SystemNavigator.pop();
      },
      child: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LottieBuilder.asset(
                  'assets/lotties/server_issue.json',
                  width: 300,
                ),
                SizedBox(height: 20),
                NormalText(
                  text: 'Oops! Connection Lost',
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: AppStringsConstants.fontFamily,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                NormalText(
                  text:
                      "It seems we've lost connection. Please try again later. Our service is temporarily unavailable, but we're working hard to get back up and running. Thank you for your patience!",
                  maxLine: 10,
                  align: TextAlign.center,
                  style: TextStyle(
                    fontFamily: AppStringsConstants.fontFamily,
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    SystemNavigator.pop();
                  },
                  child: NormalText(
                    text: 'Exit',
                    style: TextStyle(
                      fontFamily: AppStringsConstants.fontFamily,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

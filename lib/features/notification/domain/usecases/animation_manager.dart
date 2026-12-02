import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NotificationAnimationManager {
  late AnimationController controller;
  late Animation<double> scaleAnimation;
  late Animation<double> fadeAnimation;

  NotificationAnimationManager(TickerProvider vsync) {
    controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: vsync,
    );

    scaleAnimation = CurvedAnimation(
      parent: controller,
      curve: Curves.easeOutBack,
    );

    fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );
  }

  void startAnimation() {
    HapticFeedback.lightImpact();
    Timer(const Duration(milliseconds: 50), () {
      controller.forward();
    });
  }

  void dispose() {
    controller.dispose();
  }
}

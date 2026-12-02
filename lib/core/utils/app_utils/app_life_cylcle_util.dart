import 'package:flutter/material.dart';

class AppLifecycleUtil {
  static AppLifecycleUtil? _instance;
  static bool _hasTriggeredOnResume = false;
  LifecycleEventHandler? _currentObserver;

  AppLifecycleUtil._internal();

  static AppLifecycleUtil get instance {
    _instance ??= AppLifecycleUtil._internal();
    return _instance!;
  }

  LifecycleEventHandler listen({
    VoidCallback? onResume,
    VoidCallback? onPause,
    VoidCallback? onInactive,
    VoidCallback? onDetached,
  }) {
    final observer = LifecycleEventHandler(
      onResume: () {
        if (!_hasTriggeredOnResume) {
          _hasTriggeredOnResume = true;
          onResume?.call();
        }
      },
      onPause: onPause,
      onInactive: onInactive,
      onDetached: onDetached,
    );
    
    _currentObserver = observer;
    WidgetsBinding.instance.addObserver(observer);
    return observer;
  }

  void removeListener(LifecycleEventHandler observer) {
    WidgetsBinding.instance.removeObserver(observer);
    if (_currentObserver == observer) {
      _currentObserver = null;
    }
  }

  void dispose() {
    if (_currentObserver != null) {
      WidgetsBinding.instance.removeObserver(_currentObserver!);
      _currentObserver = null;
    }
  }

  void resetOnResume() {
    _hasTriggeredOnResume = false;
  }
}

class LifecycleEventHandler extends WidgetsBindingObserver {
  final VoidCallback? onResume;
  final VoidCallback? onPause;
  final VoidCallback? onInactive;
  final VoidCallback? onDetached;
  final VoidCallback? onHidden;

  LifecycleEventHandler(
      {this.onResume, this.onPause, this.onInactive, this.onDetached,this.onHidden,});

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        onResume?.call();
        break;
      case AppLifecycleState.paused:
        onPause?.call();
        break;
      case AppLifecycleState.inactive:
        onInactive?.call();
        break;
      case AppLifecycleState.detached:
        onDetached?.call();
        break;
      case AppLifecycleState.hidden:
        onHidden?.call();
        break;
    }
  }
}

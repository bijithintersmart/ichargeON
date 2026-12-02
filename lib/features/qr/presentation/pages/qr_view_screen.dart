// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/domain/entities/user_role.dart';
import 'package:lottie/lottie.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_life_cylcle_util.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/app_utils/extension.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/features.dart';
import 'package:ichargeon/features/qr/data/models/qr_model.dart';
import 'package:ichargeon/features/qr/domain/entities/enum.dart';
import 'package:ichargeon/features/qr/presentation/dialogs/promo_code_dialog.dart';
import 'package:ichargeon/features/qr/presentation/widgets/camera_permission_error_screen.dart';
import 'package:ichargeon/core/domain/services/user_role_manager.dart';

part '../widgets/qr_error_dialogs.dart';
part '../widgets/qr_permission_handler.dart';
part '../widgets/qr_scanner_overlay.dart';
part '../widgets/qr_view_appbar.dart';
part '../widgets/qr_view_sheet.dart';

class QRViewScreen extends StatefulWidget {
  const QRViewScreen({super.key, this.qrData});

  final QRDataModel? qrData;

  @override
  State<QRViewScreen> createState() => _QRViewScreenState();
}

class _QRViewScreenState extends State<QRViewScreen>
    with WidgetsBindingObserver, RouteAware {
  String? code;

  UserRole? userRole = UserRole.individual;

  String? _currentValidationQRCode;
  bool _isAnyDialogOpen = false;
  bool _isDisposed = false;
  bool _isProcessingQR = false;
  bool _isScanning = false;
  bool _isStarting = false;
  DateTime _lastScanAt = DateTime.fromMillisecondsSinceEpoch(0);

  bool _permissionErrorScreenShown = false;
  bool _permissionGranted = false;
  bool _isInitializing = true;
  bool _controllerReady = false;
  String? _qrCodeResult;
  final Duration _resetScannedCodesDuration = const Duration(seconds: 2);
  final Duration _scanDebounceDuration = const Duration(milliseconds: 800);
  final Set<String> _scannedCodes = <String>{};
  MobileScannerController? _scannerController;
  LifecycleEventHandler? _lifecycleObserver;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch (state) {
      case AppLifecycleState.resumed:
        AppLogger.logInfo('QR Screen: App resumed');
        if (mounted && !_isDisposed && _permissionGranted && !_isProcessingQR) {
          _resumeScanner();
        }
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        AppLogger.logInfo('QR Screen: App paused/inactive');
        _pauseScanner();
        break;
    }
  }

  @override
  void didPopNext() {
    AppLogger.logInfo('QR Screen: Returned from another screen');
    if (mounted && !_isDisposed && _permissionGranted && !_isProcessingQR) {
      _resumeScanner();
    }
  }

  @override
  void didPushNext() {
    AppLogger.logInfo('QR Screen: Navigating to another screen');
    _pauseScanner();
  }

  @override
  void didPush() {
    AppLogger.logInfo('QR Screen: Screen pushed (visible)');
  }

  @override
  void didPop() {
    AppLogger.logInfo('QR Screen: Screen popped (disposing)');
    _pauseScanner();
  }

  @override
  void dispose() {
    AppLogger.logInfo('QR Screen: Disposing');

    routeObserver.unsubscribe(this);
    WidgetsBinding.instance.removeObserver(this);

    if (_lifecycleObserver != null) {
      AppLifecycleUtil.instance.removeListener(_lifecycleObserver!);
      _lifecycleObserver = null;
    }

    _isDisposed = true;
    _isScanning = false;
    _isProcessingQR = false;
    _scannedCodes.clear();

    _safeDisposeController();

    AppLogger.logInfo('QR Screen: Disposed successfully');
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _permissionErrorScreenShown = false;
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initScanner();
    });
    getUserRole();
  }

  Future<void> getUserRole() async {
    userRole = UserRoleManager.instance.currentUserRole;
    AppLogger.logWarning("Role :$userRole");
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void reassemble() {
    super.reassemble();
    _resetPermissionErrorFlag();
    _safeRestartScannerOnReassemble();
  }

  Future<void> _startScanner() async {
    if (_isDisposed || !_permissionGranted) {
      AppLogger.logInfo(
          'Cannot start scanner: disposed=$_isDisposed, permission=$_permissionGranted');
      return;
    }

    if (_scannerController == null) {
      AppLogger.logError('Scanner controller is null, cannot start');
      return;
    }

    if (_isStarting || _isScanning) {
      AppLogger.logInfo(
          'Scanner already starting/running, skipping (starting=$_isStarting, scanning=$_isScanning)');
      return;
    }

    if (!_controllerReady) {
      AppLogger.logInfo('Controller not ready yet, waiting...');
      await Future.delayed(const Duration(milliseconds: 100));
      if (!_controllerReady) {
        AppLogger.logInfo('Controller still not ready, aborting start');
        return;
      }
    }

    _isStarting = true;

    try {
      AppLogger.logInfo('Starting scanner...');
      await _scannerController!.start();
      if (mounted) {
        setState(() {
          _isScanning = true;
        });
      }
      AppLogger.logInfo('Scanner started successfully');
    } catch (e, s) {
      AppLogger.logError('Failed to start scanner: $e\n$s');
      if (!_isDisposed && mounted && !_isScanning) {
        await Future.delayed(const Duration(milliseconds: 500));
        if (mounted && !_isDisposed && !_isScanning) {
          _controllerReady = false;
          _initializeScannerController();
          await Future.delayed(const Duration(milliseconds: 300));
          if (mounted && !_isDisposed && _controllerReady) {
            _isStarting = false;
            await _startScanner();
            return;
          }
        }
      }
    } finally {
      _isStarting = false;
    }
  }

  Future<void> _stopScanner() async {
    if (_isDisposed) return;

    if (_scannerController == null) {
      AppLogger.logInfo('Scanner controller already null, skipping stop');
      return;
    }

    try {
      await _scannerController!.stop();
      if (mounted) {
        setState(() {
          _isScanning = false;
        });
      }
      AppLogger.logInfo('Scanner stopped successfully');
    } catch (e, s) {
      AppLogger.logError('Failed to stop scanner: $e\n$s');
    }
  }

  void _pauseScanner() {
    if (_isDisposed) return;

    try {
      _isStarting = false;

      if (_scannerController != null) {
        _scannerController!.stop().catchError((e) {
          AppLogger.logError('pause stop error: $e');
        });
      }

      if (mounted) {
        setState(() {
          _isScanning = false;
        });
      }
      _scannedCodes.clear();
      AppLogger.logInfo('Scanner paused');
    } catch (e, s) {
      AppLogger.logError('Failed to pause scanner: $e\n$s');
    }
  }

  Future<void> _resumeScanner() async {
    if (_isDisposed || !_permissionGranted || !_controllerReady) {
      AppLogger.logInfo(
          'Cannot resume: disposed=$_isDisposed, permission=$_permissionGranted, ready=$_controllerReady');
      return;
    }

    if (_isScanning || _isStarting) {
      AppLogger.logInfo('Already scanning/starting, skipping resume');
      return;
    }

    _ensureControllerInitialized();

    try {
      _isProcessingQR = false;
      _scannedCodes.clear();

      await Future.delayed(const Duration(milliseconds: 200));

      if (!_isDisposed &&
          mounted &&
          _permissionGranted &&
          _controllerReady &&
          !_isScanning) {
        await _startScanner();
      }
      AppLogger.logInfo('Scanner resumed');
    } catch (e, s) {
      AppLogger.logError('Failed to resume scanner: $e\n$s');
    }
  }

  void packageReturnCallback(OnGoingRental? ongoing, String qrCodeValue) {
    if (ongoing != null) {
      if (ongoing.deviceType != "location") {
        AppLogger.logInfo('Non-location device, processing return directly');

        AppLoader.dismiss();

        context.read<PackageBloc>().add(
              PackageEvent.returnPackage(
                  context: context,
                  rentalId: "${ongoing.orderId}",
                  deviceId: qrCodeValue),
            );
        return;
      } else {
        final bloc = context.read<PackageBloc>();
        bloc.add(
          PackageEvent.updateSelectedPackage(
            amount: ongoing.netAmount,
            deviceId: qrCodeValue,
            rentalId: "${ongoing.orderId}",
            packageId: "${ongoing.package?.packageId}",
          ),
        );
        bloc.add(
          PackageEvent.sendPackageOtp(
            deviceId: qrCodeValue,
            showError: false,
            packageId: "${ongoing.package?.packageId}",
            orderType: OrderType.returnOrder,
          ),
        );
        return;
      }
    }
  }

  Future<void> _navigateToReturnOtpScreen(
      OnGoingRental ongoing, String qrCodeValue) async {
    AppLoader.dismiss();
    _pauseScanner();
    if (mounted) {
      context.go(
        Routes.POWERBANK_OTP,
        extra: {
          'onGoingData': ongoing,
          'deviceId': qrCodeValue,
          'deviceType': ongoing.deviceType,
          'couponCode': code,
        },
      );
      AppLogger.logInfo('Returned from OTP screen');
    }
  }

  void _initializeScannerController() {
    if (_isDisposed) return;

    try {
      if (_scannerController != null) {
        _scannerController!.dispose().catchError((e) {
          AppLogger.logError('Error disposing old controller: $e');
        });
        _scannerController = null;
      }

      _controllerReady = false;

      AppLogger.logInfo('Initializing scanner controller with autoStart=false');
      _scannerController = MobileScannerController(
        detectionSpeed: DetectionSpeed.noDuplicates,
        autoStart: false,
        facing: CameraFacing.back,
      );

      Future.delayed(const Duration(milliseconds: 150), () {
        if (!_isDisposed && _scannerController != null) {
          _controllerReady = true;
          AppLogger.logInfo('Scanner controller marked as ready');
        }
      });

      AppLogger.logInfo('Scanner controller initialized');
    } catch (e, s) {
      AppLogger.logError('Failed to initialize scanner controller: $e\n$s');
    }
  }

  void _ensureControllerInitialized() {
    if (_scannerController == null && !_isDisposed) {
      AppLogger.logInfo('Controller was null, reinitializing...');
      _initializeScannerController();
    }
  }

  Future<void> _safeDisposeController() async {
    if (_scannerController != null) {
      try {
        await _stopScanner();
        await _scannerController!.dispose();
        _scannerController = null;
        AppLogger.logInfo('Scanner disposed successfully');
      } catch (e, s) {
        AppLogger.logError('_safeDisposeController error: $e\n$s');
        _scannerController = null;
      }
    }
  }

  Future<void> _safeRestartScannerOnReassemble() async {
    if (_isDisposed) return;

    try {
      _ensureControllerInitialized();

      if (_scannerController != null) {
        await _stopScanner();
      }

      if (_permissionGranted && mounted && !_isDisposed) {
        await Future.delayed(const Duration(milliseconds: 200));
        await _startScanner();
      }
    } catch (e, s) {
      AppLogger.logError('safeRestartScannerOnReassemble: $e\n$s');

      if (!_isDisposed) {
        _initializeScannerController();
      }
    }
  }

  void _resetPermissionErrorFlag() {
    _permissionErrorScreenShown = false;
  }

  Future<void> _initScanner() async {
    if (_isDisposed) return;

    try {
      AppLogger.logInfo('Initializing scanner - checking permissions...');

      PermissionStatus status = await Permission.camera.status;

      if (!status.isGranted) {
        AppLogger.logInfo('Camera permission not granted, requesting...');
        status = await Permission.camera.request();
      }

      if (!mounted || _isDisposed) {
        AppLogger.logInfo('Widget disposed during permission check');
        return;
      }

      if (!status.isGranted) {
        AppLogger.logInfo('Camera permission denied');
        if (!_permissionErrorScreenShown) {
          _permissionErrorScreenShown = true;

          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const CameraPermissionErrorScreen(),
            ),
          );

          status = await Permission.camera.status;
        }

        if (!mounted || !status.isGranted) {
          if (context.canPop() && context.mounted) {
            context.pop();
          }
          return;
        }
      }

      AppLogger.logInfo(
          'Camera permission granted, initializing controller...');

      _initializeScannerController();

      if (mounted && !_isDisposed) {
        setState(() {
          _permissionGranted = true;
          _isInitializing = false;
        });
      }

      await Future.delayed(const Duration(milliseconds: 250));

      if (!_isDisposed &&
          mounted &&
          _scannerController != null &&
          _permissionGranted) {
        AppLogger.logInfo('Starting scanner after initialization...');
        await _startScanner();
      }
    } catch (e, s) {
      AppLogger.logError('_initScanner error: $e\n$s');
      if (mounted) {
        setState(() {
          _isInitializing = false;
        });
      }
    }
  }

  Future<T?> _showSafeDialog<T>(Future<T?> Function() builder) async {
    if (_isAnyDialogOpen || !mounted || _isDisposed) return null;
    _isAnyDialogOpen = true;
    _isProcessingQR = false;

    _pauseScanner();

    T? result;
    try {
      result = await builder();
    } catch (e, s) {
      AppLogger.logError('SafeDialog Error: $e\n$s');
    }

    _isAnyDialogOpen = false;

    await Future.delayed(const Duration(milliseconds: 300));

    if (mounted && !_isDisposed) {
      await _resumeScanner();
    }

    return result;
  }

  Future<void> _performScan(String value) async {
    if (_scannedCodes.contains(value) || _isProcessingQR) {
      AppLogger.logInfo('Duplicate scan or already processing, ignoring');
      return;
    }

    final now = DateTime.now();
    if (now.difference(_lastScanAt) < _scanDebounceDuration) {
      AppLogger.logInfo('Scan too soon, debouncing');
      return;
    }
    _lastScanAt = now;

    _scannedCodes.add(value);
    Future.delayed(_resetScannedCodesDuration, () {
      if (!_isDisposed) {
        _scannedCodes.remove(value);
      }
    });

    HapticFeedback.selectionClick();

    _isProcessingQR = true;

    await _stopScanner();

    AppLogger.logInfo('Processing QR code: $value');
    AppLoader.easyLoader(loaderWidgetSize: 60);

    try {
      if (mounted && !_isDisposed) {
        _qrCodeResult = value;
        AppLogger.logInfo('No ongoing rental, validating QR code');
        _currentValidationQRCode = value;
        final homeData = context.read<HomeBloc>().state.homeData;
        final OnGoingRental? ongoing = homeData?.onGoingRental;
        context.read<QrBloc>().add(
              QrEvent.validateQRCode(
                data: value,
                isReturn: ongoing != null,
              ),
            );
      }
    } catch (e, s) {
      AppLogger.logError("performScan error: $e\n$s");
      _showError("Failed to process QR: $e");

      _isProcessingQR = false;
      await Future.delayed(const Duration(milliseconds: 500));
      AppLoader.dismiss();

      if (mounted && !_isDisposed) {
        await _resumeScanner();
      }
    }
  }

  void _showError(String msg) {
    _isProcessingQR = false;

    _showSafeDialog(() async {
      await showQRScanErrorDialog(context, msg);
      return null;
    });
  }

  Future<void> _onBack() async {
    if (_isDisposed) return;

    _isProcessingQR = false;
    _scannedCodes.clear();
    _pauseScanner();

    if (!mounted) return;

    if (context.canPop()) {
      context.pop();
    } else {
      navigateNewScreen(
        context,
        widget.qrData?.previousRoute ?? Routes.HOME,
      );
    }
  }

  Widget _buildScanner() {
    if (_isInitializing || _scannerController == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(height: 16),
            NormalText(
              text: "Initializing camera...",
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      );
    }

    return MobileScanner(
      controller: _scannerController!,
      onDetect: (capture) {
        if (_isAnyDialogOpen ||
            !_isScanning ||
            _isDisposed ||
            _isProcessingQR ||
            !_permissionGranted ||
            _isInitializing) {
          return;
        }

        final currentRoute = ModalRoute.of(context);
        if (currentRoute == null || !currentRoute.isCurrent) {
          AppLogger.logInfo('QR Screen not current, ignoring scan');
          return;
        }

        try {
          final barcode = capture.barcodes.firstOrNull;
          final value = barcode?.rawValue;
          if (value != null && value.isNotEmpty) {
            AppLogger.logInfo('QR code detected: $value');
            _performScan(value);
          }
        } catch (e, s) {
          AppLogger.logError('onDetect error: $e\n$s');
        }
      },
      overlayBuilder: (_, contstrain) {
        return Container(
          decoration: ShapeDecoration(
            shape: OverlayShape(
              cutOutBottomOffset: 110,
              cutOutSize: context.screenWidth * .75,
            ),
          ),
        );
      },
      errorBuilder: (context, error) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, color: Colors.red, size: 48),
              SizedBox(height: 16),
              NormalText(
                text: "Camera Error",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: NormalText(
                  text:
                      "Unable to access the camera. Please check permissions and try again.",
                  align: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () async {
                  if (mounted) {
                    setState(() {
                      _isInitializing = true;
                    });
                    _initializeScannerController();
                    await Future.delayed(const Duration(milliseconds: 300));
                    await _startScanner();
                    if (mounted) {
                      setState(() {
                        _isInitializing = false;
                      });
                    }
                  }
                },
                child: Text(
                  "Retry",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _blocListener(BuildContext context, QrState state) async {
    if (state.isLoading) {
      AppLogger.logInfo('QR validation in progress, scanner paused');
      return;
    }

    AppLoader.dismiss();

    final homeData = context.read<HomeBloc>().state.homeData;
    final ongoing = homeData?.onGoingRental;
    final packageId = ongoing?.package?.packageId;

    if (state.isValid == true) {
      AppLogger.logInfo('QR code validated successfully');
      final actualQRCode = _currentValidationQRCode ?? _qrCodeResult ?? "";

      final qrData = QRDataModel(
        deviceId: actualQRCode,
        code: code,
        deviceType: state.qrValidateResponse?.deviceType,
        packageId: "${packageId ?? -1}",
        previousIndex: 0,
        previousRoute: Routes.HOME,
        routeName: Routes.PACKAGE_LISTING,
        outstandingAmount:
            double.tryParse(homeData?.userStatus?.outstandingAmount ?? ""),
      );
      if (ongoing != null) {
        AppLogger.logInfo('Ongoing rental found, processing return');
        packageReturnCallback(ongoing, ongoing.deviceId);
        return;
      }
      if (state.refferalAppliedSuccess) {
        if (context.mounted) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) {
              // if (context.canPop()) context.pop();
              Future.microtask(() {
                if (mounted && context.mounted) {
                  homeUserVerifyCheck(
                    context,
                    qrData: qrData,
                    deviceType: state.qrValidateResponse?.deviceType ?? "",
                    isReferralUser: true,
                    homeRoute: false,
                  );
                }
              });
            }
          });
          return;
        }
      }

      if (state.qrValidateResponse?.isCodeAvailable == true) {
        if (userRole?.isCorporate ?? false) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Future.microtask(() {
              if (mounted && context.mounted) {
                homeUserVerifyCheck(
                  context,
                  qrData: qrData,
                  deviceType: state.qrValidateResponse?.deviceType ?? "",
                  isReferralUser: true,
                  homeRoute: false,
                );
              }
            });
          });
          return;
        }
        if (_isAnyDialogOpen) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || _isAnyDialogOpen) return;
          _showSafeDialog(() async {
            await showModalBottomSheet(
              context: context,
              useRootNavigator: true,
              isDismissible: false,
              enableDrag: true,
              showDragHandle: true,
              isScrollControlled: true,
              barrierColor: Colors.black54,
              useSafeArea: true,
              builder: (contxt) => PromoCodeBottomSheet(
                type: BatteryDeviceTypeExtension.fromString(
                  state.qrValidateResponse?.deviceType ?? "",
                ),
                onSkip: () {
                  if (context.canPop()) {
                    context.pop();
                  }
                  homeUserVerifyCheck(
                    navigatorKey.currentContext ?? context,
                    deviceType: state.qrValidateResponse?.deviceType ?? "",
                    qrData: qrData,
                    homeRoute: false,
                  );
                },
                onApply: (appliedCode) {
                  code = appliedCode;
                  final data = state.qrValidateResponse
                      ?.copyWith(refferalCode: appliedCode);
                  if (data != null) {
                    context
                        .read<QrBloc>()
                        .add(QrEvent.applyRefferal(data: data));
                  }
                },
              ),
            );
            return null;
          });
        });
        return;
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          homeUserVerifyCheck(
            context,
            qrData: qrData,
            homeRoute: false,
            deviceType: state.qrValidateResponse?.deviceType ?? "",
          );
        }
      });
      return;
    }

    if (state.isValid == false) {
      AppLogger.logInfo('QR code validation failed');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showError(state.errorCode ?? "Invalid QR code");
        context.read<QrBloc>().add(const QrEvent.reset());
      });
    }

    _currentValidationQRCode = null;
  }

  Future<bool> _handleWillPop() async {
    if (_isAnyDialogOpen) {
      _isProcessingQR = false;
      _scannedCodes.clear();
      _pauseScanner();
      _isAnyDialogOpen = false;
      return false;
    }

    await _onBack();
    return false;
  }

  bool _handlingPackageState = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          await _handleWillPop();
        }
      },
      child: BlocListener<PackageBloc, PackageState>(
        listenWhen: (previous, current) {
          final currentRoute = ModalRoute.of(context);
          final isCurrentScreen =
              currentRoute != null && currentRoute.isCurrent;

          if (!isCurrentScreen) return false;

          return previous.otpError != current.otpError ||
              previous.otpSent != current.otpSent ||
              previous.returnError != current.returnError ||
              previous.isReturn != current.isReturn;
        },
        listener: (context, state) async {
          if (!mounted) return;
          if (_handlingPackageState) return;
          _handlingPackageState = true;

          try {
            final homeData = context.read<HomeBloc>().state.homeData;
            final OnGoingRental? ongoing = homeData?.onGoingRental;

            if (state.otpError != null) {
              AppLogger.logWarning("otp error ");

              final errorMsg = state.otpError!;
              _showError(errorMsg);

              context
                  .read<PackageBloc>()
                  .add(PackageEvent.clearData(otpError: null));
            } else if (state.otpSent == true && state.otpError == null) {
              AppLogger.logWarning("otp send");

              if (ongoing != null) {
                AppLogger.logWarning("otp onging");
                _scannerController?.stop();
                _navigateToReturnOtpScreen(ongoing, _qrCodeResult ?? "");
              }
            } else if (state.returnError != null) {
              AppLogger.logWarning("return Error");
              final errorMsg = state.returnError!;
              _showError(errorMsg);
              context
                  .read<PackageBloc>()
                  .add(PackageEvent.clearData(returnError: null));
            } else if (state.isReturn == true &&
                ongoing?.deviceType == "corporate") {
              AppLogger.logWarning("corporate return");
              context
                  .read<HomeBloc>()
                  .add(HomeEvent.initialize(preserveData: true));
              final navCtx = navigatorKey.currentContext ?? context;
              _scannerController?.stop();
              showToast("Power bank returned successfully");
              resetNavigationToHome();
              navCtx.go(Routes.HOME);
              context
                  .read<PackageBloc>()
                  .add(PackageEvent.clearData(isReturn: false));
            }
          } finally {
            _handlingPackageState = false;
          }
        },
        child: BlocConsumer<QrBloc, QrState>(
          listener: _blocListener,
          builder: (context, state) {
            final homeData = context.read<HomeBloc>().state.homeData;
            final OnGoingRental? ongoing = homeData?.onGoingRental;

            return SafeArea(
              top: false,
              child: Scaffold(
                extendBodyBehindAppBar: true,
                backgroundColor: Colors.black,
                appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(50),
                  child: QRViewAppBar(
                    onBackPressed: _onBack,
                  ),
                ),
                body: _permissionGranted
                    ? _buildScanner()
                    : Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(color: Colors.white),
                            SizedBox(height: 16),
                            NormalText(
                              text: "Requesting camera permission...",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                bottomSheet: QRViewSheet(
                  isReturn: ongoing != null,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/ongoing_order_overlay.dart';
import 'package:ichargeon/features/other/data/models/maintenance_model.dart';
import 'package:package_info_plus/package_info_plus.dart';

part 'maintenance_event.dart';
part 'maintenance_state.dart';
part 'maintenance_bloc.freezed.dart';

class MaintenanceBloc extends Bloc<MaintenanceEvent, MaintenanceState> {
  MaintenanceBloc() : super(_Initial()) {
    on<MaintenanceEvent>((event, emit) async {
      await event.when(
          started: () {},
          getMaintenanceData: () async {
            try {
              listenOverlayStyle();
              PackageInfo packageInfo = await PackageInfo.fromPlatform();
              final maintenanceEvent =
                  FirebaseDatabase.instance.ref().child('maintenance');
              maintenanceEvent.onValue.listen((DatabaseEvent eventData) {
                if (eventData.snapshot.value != null) {
                  var data = eventData.snapshot.value;
                  final MaintenanceModel maintenanceModel =
                      MaintenanceModel.fromJson(
                          (data as Map).cast<String, dynamic>());
                  if (isUpdateAvailable(
                    packageInfo.version,
                    maintenanceModel.appVersion,
                  )) {
                    ShowDialogs.showUpdateAvailableDialog(
                      navigatorKey.currentContext!,
                      currentVersion: packageInfo.version,
                      newVersion: maintenanceModel.appVersion,
                    );
                  }
                  if (maintenanceModel.maintenanceStatus) {
                    GoRouter.of(navigatorKey.currentContext!).push(
                      Routes.MAINTENACE,
                      extra: maintenanceModel,
                    );
                  } else if (maintenanceModel.forceUpdate &&
                      maintenanceModel.appVersion != packageInfo.version) {
                    GoRouter.of(navigatorKey.currentContext!).push(
                      Routes.FORCE_UPDATE,
                      extra: maintenanceModel,
                    );
                    return;
                  } else {
                    GoRouter.of(navigatorKey.currentContext!)
                        .goNamed(
                        Routes.HOME,
                        extra: ValueKey(DateTime.now().toIso8601String()));

                  }
                  if (!emit.isDone) {
                    emit(MaintenanceState.data(
                      data: maintenanceModel,
                    ));
                  }
                }
              }, onError: (error) {
                AppLogger.logError(error.toString());
              });
            } catch (e) {
              AppLogger.logError(e.toString());
            }
          });
    });
  }
}

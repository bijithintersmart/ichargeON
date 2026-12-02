import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/core/utils/services/location_services.dart';
import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';
import 'package:ichargeon/features/home/presentation/widgets/search_field_widget.dart';

class LocationBottomSheet extends StatefulWidget {
  const LocationBottomSheet({super.key});

  @override
  State<LocationBottomSheet> createState() => _LocationBottomSheetState();
}

class _LocationBottomSheetState extends State<LocationBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                Icons.my_location_rounded,
              ),
              title: NormalText(
                text: "Location permisson is off",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  letterSpacing: .9,
                ),
              ),
              trailing: PrimaryButton.color(
                  onPressed: () async {
                    Navigator.pop(context);
                    await LocationService.openLocationSettings().then((value) {
                      if (value) {
                        Future.delayed(Duration(seconds: 1), () {
                          if (value && context.mounted) {
                            context
                                .read<HomeBloc>()
                                .add(HomeEvent.getCurrentLocation());
                          }
                        });
                      }
                    });
                  },
                  minimumSize: Size(80, 35),
                  backgroundColor: Colors.white,
                  child: NormalText(
                    text: "GRANT",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      letterSpacing: .9,
                      color: AppColors.secondary,
                    ),
                  )),
            ),
            ListTile(
                leading: Icon(Icons.history),
                title: NormalText(
                  text: GlobalLocalStorage().getString(
                          GlobalLocalStorageKeys.USER_LAST_LOCATION) ??
                      "Last Location",
                )),
            NormalText(
              text:
                  "Enable your location to find the nearest power bank stations, or you can search manually",
              style: TextStyle(
                fontFamily: AppStringsConstants.fontFamily,
                fontSize: 15,
                letterSpacing: 1.2,
              ),
            ),SizedBox(height: 10,),
            SearchFieldWidget(
              heroTag: 'locaton_dialog_search',
              onPressed: () {
              Navigator.pop(context);
                context.push(
                  Routes.SEARCH,
                  extra: 'locaton_dialog_search',
                );
            },),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/app_utils/extension.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/app_empty_state.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/drawer_icon.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/error_screen.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/loading.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/rentals/presentation/bloc/rental_bloc.dart';
import 'package:ichargeon/features/rentals/presentation/widgets/rental_item.dart';
import 'package:ichargeon/skeleton.dart';

class RentalScreen extends StatefulWidget {
  const RentalScreen({super.key});

  @override
  State<RentalScreen> createState() => _RentalScreenState();
}

class _RentalScreenState extends State<RentalScreen> {
  @override
  void initState() {
    super.initState();
    context.read<RentalBloc>().add(RentalEvent.loadRentalHistory());
  }

  void onBackCallBack() {
      navigateNewScreen(context, Routes.HOME);
    navController.updateOnTap(null, index: 0);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) onBackCallBack();
      },
      child: Scaffold(
        extendBody: true,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => onBackCallBack(),
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          title: NormalText(
            text: "Rental History",
            align: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
          actions: [
            DrawerIcon(),
          ],
        ),
        body: RefreshIndicator.adaptive(
          onRefresh: () {
            context.read<RentalBloc>().add(RentalEvent.loadRentalHistory());
            return Future.value();
          },
          child: BlocBuilder<RentalBloc, RentalState>(
            builder: (context, state) {
              return state.when(
                  initial: () => SizedBox(),
                  loading: () => AppLoaderWidget(),
                  error: (error) => ErrorScreen(
                        onPressed: () {
                          context
                              .read<RentalBloc>()
                              .add(RentalEvent.loadRentalHistory());
                        },
                        message: error ?? "Something went wrong",
                      ),
                  rentalDataLoaded: (data) {
                    if (data.isEmpty) {
                      return AppEmptyState();
                    }
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          ListView.separated(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            itemBuilder: (_, i) {
                              var rental = data[i];
                              return RentalItemWidget(
                                rentalData: rental,
                              );
                            },
                            separatorBuilder: (_, __) {
                              return SizedBox(
                                height: 10,
                              );
                            },
                            itemCount: data.length,
                          ),
                          SizedBox(
                            height: context.screenHeight * .15,
                          )
                        ],
                      ),
                    );
                  });
            },
          ).animate().fadeIn(duration: 350.ms),
        ),
      ),
    );
  }
}

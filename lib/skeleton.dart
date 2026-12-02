import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/drawer_widget.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/ongoing_order_overlay.dart';
import 'package:ichargeon/features/home/presentation/widgets/bottom_navbar.dart';
import 'package:ichargeon/features/home/presentation/widgets/gnav.dart';
import 'package:ichargeon/features/other/presentation/bloc/maintenance_bloc.dart';

final CustomGNavController navController = CustomGNavController();

class Skeleton extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  const Skeleton({super.key, required this.navigationShell});

  @override
  State<Skeleton> createState() => SkeletonState();
}

class SkeletonState extends State<Skeleton> {
  @override
  void didChangeDependencies() {
    BlocProvider.of<MaintenanceBloc>(context)
        .add(MaintenanceEvent.getMaintenanceData());
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (_, __) {
        // if (activeIndex != 0) {
        //   setState(() {
        //     activeIndex = 0;
        //   });
        // }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        key: scaffoldKey,
        endDrawer: DrawerWidget(),
        onEndDrawerChanged: (open) => ongoingDrawerOpen.value = open,
        extendBody: true,
        body: widget.navigationShell,
        bottomNavigationBar: BottomNavbar(
          navController: navController,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/features/home/presentation/views/basic_page.dart';
import 'package:property_management/features/home/presentation/views/widgets/menu_screen_page.dart';

class ZoomDrawerPage extends StatelessWidget {
  ZoomDrawerPage({super.key});
  final ZoomDrawerController _zoomDrawerController = ZoomDrawerController();
  @override
  Widget build(BuildContext context) {
    return ZoomDrawer(
      angle: 0,
      mainScreenTapClose: true,
      mainScreenAbsorbPointer: false,
      menuScreenWidth: MediaQuery.sizeOf(context).width * 0.6,
      menuBackgroundColor: darkGreen,
      slideWidth: MediaQuery.sizeOf(context).width * 0.6,
      mainScreenScale: 0.1,
      borderRadius: 50,
      menuScreen: MenuScreenPage(),
      mainScreen: BasicPage(controller: _zoomDrawerController),
    );
  }
}

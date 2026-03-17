import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class ConvexBottomBar extends StatefulWidget {
  const ConvexBottomBar({super.key, this.ontap, required this.currentIndex});
  final int currentIndex;
  final void Function(int)? ontap;

  @override
  State<ConvexBottomBar> createState() => _ConvexBottomBarState();
}

class _ConvexBottomBarState extends State<ConvexBottomBar> {
  @override
  Widget build(BuildContext context) {
    return ConvexAppBar(
      elevation: 3,
      shadowColor: shadowColor,
      backgroundColor: Colors.white,
      color: Colors.black,
      activeColor: darkGreen,
      style: TabStyle.flip,
      curveSize: 60.h,
      items: [
        TabItem(icon: Icons.home, title: 'Home'),
        TabItem(icon: Icons.notifications, title: 'Notification'),
        TabItem(icon: FontAwesomeIcons.plus, title: 'Add'),
        TabItem(icon: FontAwesomeIcons.gratipay, title: 'Favorite'),
        TabItem(icon: Icons.my_location, title: 'Map'),
      ],
      initialActiveIndex: widget.currentIndex,
      onTap: widget.ontap,
    );
  }
}

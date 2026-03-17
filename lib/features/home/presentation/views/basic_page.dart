import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/header_section.dart';
import 'package:property_management/core/widgets/show_screen_to_login.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/presentation/views/add_property_page.dart';
import 'package:property_management/features/chat/presentation/views/chatview.dart';
import 'package:property_management/features/favourite/presentation/views/favourite_view.dart';
import 'package:property_management/features/home/presentation/views/home_page.dart';
import 'package:property_management/features/home/presentation/views/widgets/convex_bottom_bar.dart';
import 'package:property_management/features/map/views/map_page.dart';
import 'package:property_management/features/notification/presentation/views/notifications_page.dart';

class BasicPage extends StatefulWidget {
  const BasicPage({super.key, required this.controller});
  final ZoomDrawerController controller;
  @override
  State<BasicPage> createState() => _BasicPageState();
}

class _BasicPageState extends State<BasicPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    NotificationsPage(),
    AddPropertyPage(),
    FavouriteView(),
    MapPage(),
  ];

  Future<bool> _onWillPop() async {
    final drawerController = ZoomDrawer.of(context);
    if (drawerController != null && drawerController.isOpen()) {
      drawerController.close();
      return false;
    }
    if (_currentIndex != 0) {
      setState(() {
        _currentIndex = 0;
      });
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final token = CacheHelper.getString(key: ApiKey.accessToken);
    final isLoggedIn = token != null && token.isNotEmpty;
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 3,
          shadowColor: shadowColor,
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: Icon(
              FontAwesomeIcons.barsStaggered,
              size: 22.h,
              color: Colors.black,
            ),
            onPressed: () {
              ZoomDrawer.of(context)!.toggle();
            },
          ),
          title: Text('AQAR ELITE', style: Styles.styleSemiBold18),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: isLoggedIn
                  ? () {
                    
                  Navigator.push(
                 context,
                MaterialPageRoute(
                builder: (context) {
                return Chatview();
              },
            ),
          );
               




                  }
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Scaffold(
                              appBar: PreferredSize(
                                preferredSize: Size.fromHeight(60.h),
                                child: HeaderSection(
                                  titleSize: 20.h,
                                  height: 0.12.h,
                                  topPadding: 8.h,
                                  title: 'Chats',
                                ),
                              ),
                              backgroundColor: Colors.white,
                              body: ShowScreenToLogin(),
                            );
                          },
                        ),
                      );
                    },
              icon: Icon(
                FontAwesomeIcons.facebookMessenger,
                size: 25.h,
                color: Colors.black,
              ),
            ),
            SizedBox(width: 10.h),
          ],
        ),
        bottomNavigationBar: ConvexBottomBar(
          key: ValueKey(_currentIndex),
          currentIndex: _currentIndex,
          ontap: (int index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
        body: _pages[_currentIndex],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/notification/presentation/views/widgets/custom_container_notification.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: 20,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: 30.h,
                  right: 30.h,
                  bottom: 10.h,
                  top: 25.h,
                ),
                child: CustomContainerNotification(),
              ),
              Positioned(
                top: 0,
                left: 0,
                child: CircleAvatar(
                  radius: 38.h,
                  backgroundColor: Colors.transparent,
                  child: Icon(
                    FontAwesomeIcons.solidBell,
                    size: 30,
                    color: lightGreen,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// features/user/Editprofile&setting/presentation/views/widgets/profilelisttile_view_body.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';

class ProfilelisttileViewBody extends StatelessWidget {
  final String location;
  final String phone;
  final String email;
  final String birthDate;
  const ProfilelisttileViewBody({
    super.key,
    required this.location,
    required this.email,
    required this.phone,
    required this.birthDate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(
            FontAwesomeIcons.locationDot,
            color: appTheme.green900,
            size: 30,
          ),
          title: Text(location, style: Styles.styleSemiBold18),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.email, color: appTheme.green900, size: 30),
          title: Text(email, style: Styles.styleSemiBold18),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(FontAwesomeIcons.phone, color: appTheme.green900),
          title: Text(phone, style: Styles.styleSemiBold18),
        ),

        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(FontAwesomeIcons.calendarDay, color: appTheme.green900),
          title: Text(
            birthDate,
            style: Styles.styleSemiBold18.copyWith(color: lightGreen),
          ),
        ),
      ],
    );
  }
}

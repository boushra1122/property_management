import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/show_message_to_login.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/Authorizedoffice/presentation/views/authorizedoffice_view.dart';
import 'package:property_management/features/add_property/presentation/views/my_properties_page.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/profile_view.dart';
import 'package:property_management/features/guide/presentation/views/guide_view.dart';
import 'package:property_management/features/language/presentation/views/language_section_page.dart';
import 'package:property_management/features/auth/logout/presentation/views/logout_view.dart';

class ListTileSection extends StatelessWidget {
  const ListTileSection({super.key});

  @override
  Widget build(BuildContext context) {
    final token = CacheHelper.getString(key: ApiKey.accessToken);
    final isLoggedIn = token != null && token.isNotEmpty;
    return Padding(
      padding: EdgeInsets.only(left: 15.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListTile(
            leading: Icon(
              FontAwesomeIcons.user,
              color: Colors.white,
              size: 25.h,
            ),
            title: Text(
              'My Profile',
              style: Styles.styleSemiBold16.copyWith(color: Colors.white),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileView()),
              );
            },
          ),
          SizedBox(height: 16.h),
          ListTile(
            leading: Icon(
              FontAwesomeIcons.building,
              color: Colors.white,
              size: 25.h,
            ),
            title: Text(
              'My Properties',
              style: Styles.styleSemiBold16.copyWith(color: Colors.white),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return MyPropertiesPage();
                  },
                ),
              );
            },
          ),
          SizedBox(height: 16.h),
          ListTile(
            leading: Icon(
              FontAwesomeIcons.mapLocationDot,
              color: Colors.white,
              size: 25.h,
            ),
            title: Text(
              'Area Guide',
              style: Styles.styleSemiBold16.copyWith(color: Colors.white),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => GuideView()),
              );
            },
          ),
          SizedBox(height: 16.h),
          ListTile(
            leading: Icon(
              FontAwesomeIcons.landmark,
              color: Colors.white,
              size: 25,
            ),
            title: Text(
              'Followed offices',
              style: Styles.styleSemiBold16.copyWith(
                fontSize: 15.h,
                color: Colors.white,
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AuthorizedofficeView()),
              );
            },
          ),
          SizedBox(height: 16.h),
          LanguageSection(),
          SizedBox(height: 16.h),
          isLoggedIn
              ? LogoutView()
              : ListTile(
                  leading: Icon(
                    FontAwesomeIcons.arrowRightFromBracket,
                    color: Colors.white,
                    size: 25,
                  ),
                  title: Text(
                    'Register',
                    style: Styles.styleSemiBold16.copyWith(color: Colors.white),
                  ),
                  onTap: () => showMessageToLogin(context),
                ),
        ],
      ),
    );
  }
}

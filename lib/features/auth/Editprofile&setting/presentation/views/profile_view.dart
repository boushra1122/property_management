// features/auth/Editprofile&setting/presentation/views/profile_view.dart
import 'package:flutter/material.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/widgets/header_section.dart';
import 'package:property_management/core/widgets/show_screen_to_login.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/profile_view_body.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final token = CacheHelper.getString(key: ApiKey.accessToken);
    final isLoggedIn = token != null && token.isNotEmpty;
    return isLoggedIn
        ? const ProfileViewBody()
        : Scaffold(
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(60.h),
              child: HeaderSection(
                titleSize: 20.h,
                height: 0.12.h,
                topPadding: 4.h,
                title: 'My Profile',
              ),
            ),
            backgroundColor: Colors.white,
            body: ShowScreenToLogin(),
          );
  }
}

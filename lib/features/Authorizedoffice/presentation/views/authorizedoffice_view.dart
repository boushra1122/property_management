// Features/Authorizedoffice/presentation/views/authorizedoffice_view.dart
import 'package:flutter/material.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/widgets/header_section.dart';
import 'package:property_management/core/widgets/show_screen_to_login.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/Authorizedoffice/presentation/views/widgets/authorizedoffice_view_body.dart';

class AuthorizedofficeView extends StatelessWidget {
  const AuthorizedofficeView({super.key});

  @override
  Widget build(BuildContext context) {
    final token = CacheHelper.getString(key: ApiKey.accessToken);
    final isLoggedIn = token != null && token.isNotEmpty;
    return isLoggedIn
        ? AuthorizedofficeViewBody()
        : Scaffold(
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(65.h),
              child: HeaderSection(
                titleSize: 20.h,
                height: 0.13.h,
                topPadding: 4.h,
                title: 'My Authorized Office',
              ),
            ),
            backgroundColor: Colors.white,
            body: ShowScreenToLogin(),
          );
  }
}

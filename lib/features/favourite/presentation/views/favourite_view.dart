// Features/favourite/presentation/views/favourite_view.dart
import 'package:flutter/material.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/widgets/show_screen_to_login.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/features/favourite/presentation/views/widgets/favourite_view_body.dart';

class FavouriteView extends StatelessWidget {
  const FavouriteView({super.key});

  @override
  Widget build(BuildContext context) {
    final token = CacheHelper.getString(key: ApiKey.accessToken);
    final isLoggedIn = token != null && token.isNotEmpty;
    return isLoggedIn ? FavouriteViewBody() : ShowScreenToLogin();
  }
}

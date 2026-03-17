// features/Authorizedoffice/presentation/views/widgets/authorizedofficeappar_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';

class AuthorizedofficeapparViewBody extends StatelessWidget {
  const AuthorizedofficeapparViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      backgroundColor: appTheme.whiteCustom,
      expandedHeight: 50.h,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: appTheme.colorFF4D6A),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Text(
        "Followed Offices",
        style: TextStyleHelper.instance.title22BoldInter.copyWith(
          fontWeight: FontWeight.bold,
          color: appTheme.colorFF4D6A,
        ),
      ),
      centerTitle: false,
    );
  }
}

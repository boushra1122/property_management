// features/auth/Editprofile&setting/presentation/views/widgets/profilebody_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/auth/Editprofile&setting/data/model/profilemodel.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/profilebodyimage_view_body.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/profilelisttile_view_body.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/profiletext_view_body.dart';

class ProfilebodyViewBody extends StatelessWidget {
  final String location;
  final String phone;
  final String email;
  final String birthDate;
  final String name;
  final String jobTitle;
  final User profileuser;
  const ProfilebodyViewBody({
    super.key,
    required this.location,
    required this.phone,
    required this.birthDate,
    required this.name,
    required this.jobTitle,
    required this.profileuser,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -25),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 30.h),
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40.h),
            topRight: Radius.circular(40.h),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ProfilebodyimageViewBody(profileuser: profileuser),
            SizedBox(height: 20.h),
            ProfiletextViewBody(name: name, jobTitle: jobTitle),
            SizedBox(height: 30.h),
            ProfilelisttileViewBody(
              email: email,
              location: location,
              phone: phone,
              birthDate: birthDate,
            ),
          ],
        ),
      ),
    );
  }
}

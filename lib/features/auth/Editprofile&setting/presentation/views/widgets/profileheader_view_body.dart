// features/auth/Editprofile&setting/presentation/views/widgets/profileheader_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';

class ProfileheaderViewBody extends StatelessWidget {
  const ProfileheaderViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height*0.27,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: kListColor3,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Text(
          "My Profile",
          style: Styles.styleBold24.copyWith(color: Colors.white)
        ),
      ),
    );
  }
}

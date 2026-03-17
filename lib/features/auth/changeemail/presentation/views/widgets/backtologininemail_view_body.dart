// features/auth/changeemail/presentation/views/widgets/backtologininemail_view_body.dart


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/profile_view.dart';


class BacktologininemailViewBody extends StatelessWidget {
  const BacktologininemailViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,

      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: kListColor,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ProfileView()),
            );
          },
          child: Text(
            'Success'.tr,
            style: TextStyleHelper.instance.title18BoldPoppins.copyWith(
              color: appTheme.whiteCustom,
            ),

          ),
        ),
      ),
    );
  }
}

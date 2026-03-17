// features/auth/changepassword/presentation/views/widgets/successpassword_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/widgets/backtologin_view_body.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/widgets/headersuccess_view_body.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/widgets/successiconpassword_view_body.dart';

class SuccesspasswordViewBody extends StatelessWidget {
  const SuccesspasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 32.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 180.h),

                SuccessiconpasswordViewBody(),
                SizedBox(height: 32.h),

                HeadersuccessViewBody(),
                SizedBox(height: 48.h),
                BacktologinViewBody(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// features/auth/changeemail/presentation/views/widgets/successemail_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/features/auth/changeemail/presentation/views/widgets/backtologininemail_view_body.dart';
import 'package:property_management/features/auth/changeemail/presentation/views/widgets/headeremailsuccess_view_body.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/widgets/successiconpassword_view_body.dart';

class SuccessemailViewBody extends StatelessWidget {
  const SuccessemailViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 180),

                SuccessiconpasswordViewBody(),
                const SizedBox(height: 32),

                HeaderemailsuccessViewBody(),
                const SizedBox(height: 48),
                BacktologininemailViewBody(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/widgets/custom_confirm_dialog.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/auth/login/presentation/views/login_page.dart';

void showMessageToLogin(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return CustomConfirmDialog(
        title: 'alert',
        content: 'You must be logged in to continue.',
        icon: FontAwesomeIcons.question,
        onConfirm: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) {
                return LoginPage();
              },
            ),
          );
        },
        confirmText: 'Login',
        sizeIcon: 40.h,
      );
    },
  );
}

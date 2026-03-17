// features/auth/changepassword/presentation/views/forgetpassword_view.dart

import 'package:flutter/material.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/widgets/forgetpassword_view_body.dart';

class ForgetpasswordView extends StatelessWidget {
  const ForgetpasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ForgetpasswordViewBody());
  }
}

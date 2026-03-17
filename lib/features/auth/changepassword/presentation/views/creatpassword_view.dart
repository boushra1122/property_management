// features/auth/changepassword/presentation/views/creatpassword_view.dart

import 'package:flutter/material.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/widgets/creatpassword_view_body.dart';

class CreatpasswordView extends StatelessWidget {
  final String email;

  const CreatpasswordView({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: CreatpasswordViewBody(email: email));
  }
}

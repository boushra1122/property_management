// features/auth/otp/presentation/views/otpvertication_view.dart
import 'package:flutter/material.dart';

import 'package:property_management/features/auth/otp/presentation/views/widgets/otpvertication_view_body.dart';

class OtpverticationView extends StatelessWidget {
  final Function(BuildContext) onNext;
  final String email;

  const OtpverticationView({
    super.key,
    required this.onNext,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: OtpverticationViewbody(onNext: onNext, email: email),
    );
  }
}

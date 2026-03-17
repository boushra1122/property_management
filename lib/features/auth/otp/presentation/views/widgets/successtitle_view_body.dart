// Features/Otp/presentation/views/widgets/successtitle_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/styles.dart';

class SuccesstitleViewBody extends StatelessWidget {
  const SuccesstitleViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Success!',
      style: Styles.styleBold22.copyWith(height: 1.23),
    );
  }
}

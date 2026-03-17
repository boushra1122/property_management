// features/user/changepassword/presentation/views/widgets/backpage_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';

class BackpageViewBody extends StatelessWidget {
  const BackpageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        Navigator.pop(context);
      },
      icon: Icon(Icons.arrow_back, size: 30, color: appTheme.colorFF4D6A),
      padding: const EdgeInsets.only(top: 12, right: 30),
      constraints: const BoxConstraints(),
      splashRadius: 24,
    );
  }
}

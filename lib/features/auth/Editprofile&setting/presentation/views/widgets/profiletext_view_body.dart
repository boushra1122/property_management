// features/user/Editprofile&setting/presentation/views/widgets/profiletext_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';

class ProfiletextViewBody extends StatelessWidget {
  final String name;
  final String jobTitle;
  const ProfiletextViewBody({
    super.key,
    required this.name,
    required this.jobTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          name,
          style: Styles.styleBold24.copyWith(color: darkGreen)
        ),

        Text(
          jobTitle,
          style: Styles.styleSemiBold20
        ),
      ],
    );
  }
}

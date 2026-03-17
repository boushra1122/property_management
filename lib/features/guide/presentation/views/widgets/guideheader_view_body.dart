// features/guide/presentation/views/widgets/guideheader_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/guide/presentation/views/widgets/searchicon_view_body.dart';
import 'package:property_management/features/guide/presentation/views/widgets/selectstate_view_body.dart';
import 'package:property_management/features/guide/presentation/views/widgets/textfieldsearch_view_body.dart';

class GuideheaderViewBody extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  const GuideheaderViewBody({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TextfieldsearchViewBody(controller: controller, onChanged: onChanged),
        SizedBox(width: 5.h),
        SearchiconViewBody(),
        SelectstateViewBody(),
      ],
    );
  }
}

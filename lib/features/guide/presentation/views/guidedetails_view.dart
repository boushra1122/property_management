// Features/guide/presentation/views/guidedetails_view.dart
import 'package:flutter/material.dart';
import 'package:property_management/features/guide/presentation/views/widgets/guidedetails_view_body.dart';

class GuidedetailsView extends StatelessWidget {
  final String placeTitle;
  final String description;
  const GuidedetailsView({
    super.key,
    required this.placeTitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return GuidedetailsViewBody(
      placeTitle: placeTitle,
      description: description,
    );
  }
}

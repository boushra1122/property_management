// features/guide/presentation/views/widgets/searchicon_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';

class SearchiconViewBody extends StatelessWidget {
  const SearchiconViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 1),
      child: Icon(Icons.search_sharp, color: appTheme.colorFF4D6A, size: 30),
    );
  }
}

// Features/guide/presentation/views/widgets/scrollbar_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/features/guide/presentation/views/widgets/regiondetails_view_body.dart';

class ScrollbarViewBody extends StatefulWidget {
  final String placeTitle;
  final String description;
  const ScrollbarViewBody({
    super.key,
    required this.placeTitle,
    required this.description,
  });

  @override
  State<ScrollbarViewBody> createState() => _ScrollbarViewBodyState();
}

class _ScrollbarViewBodyState extends State<ScrollbarViewBody> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _scrollController,
      thumbVisibility: true,
      trackVisibility: true,
      child: RegiondetailsViewBody(
        scrollController: _scrollController,
        placeTitle: widget.placeTitle,
        description: widget.description,
      ),
    );
  }
}

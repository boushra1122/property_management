import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/home/data/models/properties_reels_model.dart';
import 'package:property_management/features/home/presentation/views/widgets/horizontal_video_property_list.dart';
import 'package:property_management/features/home/presentation/views/widgets/video_property_item.dart';

class VideoListViewHomeSection extends StatelessWidget {
  const VideoListViewHomeSection({
    super.key,
    required this.widget,
    required this.reels,
    required this.isLoadingMore,
  });

  final HorizontalVideoPropertyList widget;
  final List<PropertiesReelsModel> reels;
  final bool isLoadingMore;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: shadowColor!.withOpacity(0.05),
      height: MediaQuery.of(context).size.height * 0.35,
      child: ListView.builder(
        controller: widget.scrollController,
        scrollDirection: Axis.horizontal,
        itemCount: reels.length + (isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= reels.length) {
            return SizedBox(
              width: 100.h,
              child: const Center(
                child: SpinKitFadingCircle(color: lightGreen),
              ),
            );
          }
          final item = reels[index];
          return VideoPropertyItem(
            videoUrl: item.video,
            title: item.propertyTypeName,
            reels: reels,
            initialIndex: index,
          );
        },
      ),
    );
  }
}

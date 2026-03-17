import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core/widgets/video_player_screen.dart';

class MyPropertyVideoPlayer extends StatelessWidget {
  final String videoUrl;

  const MyPropertyVideoPlayer({super.key, required this.videoUrl});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 28.h,
      backgroundColor: lightGreen,
      child: Tooltip(
        message: 'Play video',
        textStyle: Styles.styleBold10.copyWith(color: Colors.white),
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(8.h),
        ),
        preferBelow: false,
        verticalOffset: 30.h,
        child: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => VideoPlayerScreen(url: videoUrl),
              ),
            );
          },
          icon: Icon(FontAwesomeIcons.play, size: 28.h, color: Colors.white),
        ),
      ),
    );
  }
}

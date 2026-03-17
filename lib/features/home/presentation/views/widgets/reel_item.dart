import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/home/data/models/properties_reels_model.dart';
import 'package:property_management/features/home/presentation/views/widgets/reel_item_info_section.dart';
import 'package:video_player/video_player.dart';

class ReelItem extends StatefulWidget {
  final PropertiesReelsModel reel;

  const ReelItem({super.key, required this.reel});

  @override
  State<ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<ReelItem> {
  late VideoPlayerController _controller;
  bool isPlaying = true;
  bool showIcon = false;
  IconData iconData = Icons.play_arrow;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.reel.video)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _controller.setLooping(true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        isPlaying = false;
        iconData = FontAwesomeIcons.play;
      } else {
        _controller.play();
        isPlaying = true;
        iconData = FontAwesomeIcons.pause;
      }
      showIcon = true;
    });
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => showIcon = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: _controller.value.isInitialized
              ? GestureDetector(
                  onTap: _togglePlayPause,
                  child: AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  ),
                )
              : const Center(child: SpinKitFadingCircle(color: Colors.white)),
        ),
        if (showIcon)
          Center(
            child: Icon(
              iconData,
              color: Colors.white.withOpacity(0.8),
              size: 50.h,
            ),
          ),
        ReelItemInfoSection(reel: widget.reel),
      ],
    );
  }
}

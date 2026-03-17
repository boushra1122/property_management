import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core/widgets/header_section.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String? url;
  final String? assetPath;
  final File? file;

  const VideoPlayerScreen({super.key, this.url, this.assetPath, this.file});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  VideoPlayerController? _controller;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    if (widget.url != null) {
      _controller = VideoPlayerController.network(widget.url!);
    } else if (widget.file != null) {
      _controller = VideoPlayerController.file(widget.file!);
    } else if (widget.assetPath != null) {
      _controller = VideoPlayerController.asset(widget.assetPath!);
    } else {
      return;
    }

    await _controller!.initialize();
    _controller!.setLooping(true);
    _controller!.play();
    setState(() {});
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null) {
      return const Scaffold(
        body: Center(child: SpinKitFadingCircle(color: lightGreen)),
      );
    }
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          HeaderSection(height: 0.09.h, topPadding: 0, title: ''),
          Expanded(
            child: Center(
              child: _controller!.value.isInitialized
                  ? AspectRatio(
                      aspectRatio: _controller!.value.aspectRatio,
                      child: VideoPlayer(_controller!),
                    )
                  : const SpinKitFadingCircle(color: lightGreen),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: lightGreen,
        foregroundColor: Colors.white,
        elevation: 20,
        onPressed: () {
          setState(() {
            _controller!.value.isPlaying
                ? _controller!.pause()
                : _controller!.play();
          });
        },
        child: Icon(
          _controller!.value.isPlaying
              ? FontAwesomeIcons.pause
              : FontAwesomeIcons.play,
        ),
      ),
    );
  }
}

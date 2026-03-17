// features/chat/presentation/views/widgets/storyviewpage.dart
// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:video_player/video_player.dart';

class Storyviewpage extends StatefulWidget {
  final String videoPath;
  final String officeName;
  const Storyviewpage({
    super.key,
    required this.videoPath,
    required this.officeName,
  });

  @override
  State<Storyviewpage> createState() => _StoryviewpageState();
}

class _StoryviewpageState extends State<Storyviewpage> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    try {
      final path = widget.videoPath;

      if (path.startsWith("http")) {
        _controller = VideoPlayerController.network(path);
      } else if (File(path).existsSync()) {
        _controller = VideoPlayerController.file(File(path));
      } else {
        _controller = VideoPlayerController.asset(path);
      }

      await _controller!.initialize();
      setState(() => _isInitialized = true);
      _controller!.play();
    } catch (e, stack) {
      debugPrint("❌ Video init error: $e");
      debugPrintStack(stackTrace: stack);
      setState(
        () => _errorMessage = "Failed to load video. Check format/connection.",
      );
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorFF4D6A,
      appBar: AppBar(
        title: Text(
          widget.officeName,
          style: TextStyleHelper.instance.headline25Bold,
        ),
        backgroundColor: appTheme.whiteCustom,
      ),
      body: Center(
        child: _errorMessage != null
            ? Text(
                _errorMessage!,
                style: TextStyleHelper.instance.title16.copyWith(
                  color: appTheme.whiteCustom,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              )
            : _isInitialized
            ? AspectRatio(
                aspectRatio: _controller!.value.aspectRatio,
                child: VideoPlayer(_controller!),
              )
            : const CircularProgressIndicator(),
      ),
      floatingActionButton: (_controller != null && _isInitialized)
          ? FloatingActionButton(
              backgroundColor: Colors.white,
              onPressed: () {
                setState(() {
                  if (_controller!.value.isPlaying) {
                    _controller!.pause();
                  } else {
                    _controller!.play();
                  }
                });
              },
              child: Icon(
                _controller!.value.isPlaying ? Icons.pause : Icons.play_arrow,
                color: Colors.black,
              ),
            )
          : null,
    );
  }
}

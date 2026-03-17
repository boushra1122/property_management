import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/home/data/models/properties_reels_model.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:property_management/features/home/presentation/views/widgets/reels_screen.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class VideoPropertyItem extends StatefulWidget {
  final String videoUrl;
  final String title;
  final int initialIndex;
  final List<PropertiesReelsModel> reels;
  const VideoPropertyItem({
    super.key,
    required this.videoUrl,
    required this.title,
    required this.initialIndex,
    required this.reels,
  });

  @override
  State<VideoPropertyItem> createState() => _VideoPropertyItemState();
}

class _VideoPropertyItemState extends State<VideoPropertyItem> {
  Uint8List? _thumbnail;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadThumbnail();
  }

  void _loadThumbnail() async {
    try {
      final tempDir = await getTemporaryDirectory();
      final filePath = '${tempDir.path}/${widget.videoUrl.hashCode}.mp4';
      File file;
      if (await File(filePath).exists()) {
        file = File(filePath);
      } else {
        final response = await http.get(Uri.parse(widget.videoUrl));
        file = File(filePath)..writeAsBytesSync(response.bodyBytes);
      }
      final thumb = await VideoThumbnail.thumbnailData(
        video: file.path,
        imageFormat: ImageFormat.JPEG,
        maxWidth: 200,
        quality: 75,
      );
      if (!mounted) return;
      setState(() {
        _thumbnail = thumb;
        _loading = false;
      });
    } catch (e) {
      print('Thumbnail error: $e');
      if (!mounted) return;
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ReelsScreen(
              reels: widget.reels,
              initialIndex: widget.initialIndex,
            ),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(left: 20.h, top: 10.h, bottom: 10.h),
        width: MediaQuery.of(context).size.width * 0.45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: lightGreen),
          color: Colors.white,
        ),
        child: _loading
            ? const Center(child: SpinKitFadingCircle(color: lightGreen))
            : (_thumbnail != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.memory(_thumbnail!, fit: BoxFit.cover),
                          Center(
                            child: Icon(
                              Icons.play_circle_fill,
                              color: Colors.white,
                              size: 48.h,
                            ),
                          ),
                        ],
                      ),
                    )
                  : const Center(child: Icon(Icons.error))),
      ),
    );
  }
}

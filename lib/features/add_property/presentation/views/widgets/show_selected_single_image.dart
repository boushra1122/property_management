import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class ShowSelectedSingleImage extends StatelessWidget {
  final AssetEntity image;
  final VoidCallback onRemove;

  const ShowSelectedSingleImage({
    super.key,
    required this.image,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _buildThumbnail(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: SpinKitFadingCircle(color: lightGreen));
        }
        return snapshot.data!;
      },
    );
  }

  Future<Widget> _buildThumbnail() async {
    final thumb = await image.thumbnailDataWithSize(
      const ThumbnailSize(200, 200),
    );

    return Stack(
      children: [
        Container(
          height: 200.h,
          width: 200.h,
          decoration: BoxDecoration(
            border: Border.all(color: lightGreen, width: 2),
            borderRadius: BorderRadius.circular(16),
          ),
          child: thumb != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.memory(thumb, fit: BoxFit.cover),
                )
              : const SizedBox(),
        ),
        Positioned(
          top: 6.h,
          right: 6.h,
          child: InkWell(
            onTap: onRemove,
            child: CircleAvatar(
              backgroundColor: Colors.black54,
              radius: 14.h,
              child: Icon(
                FontAwesomeIcons.xmark,
                size: 16.h,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

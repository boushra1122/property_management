import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class ShowSelectedMultiImages extends StatelessWidget {
  final List<AssetEntity> images;
  final void Function(int index) onRemove;

  const ShowSelectedMultiImages({
    super.key,
    required this.images,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: images.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemBuilder: (context, index) {
        final image = images[index];
        return FutureBuilder<Widget>(
          future: _buildThumbnail(image, index),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: SpinKitFadingCircle(color: lightGreen),
              );
            }
            return snapshot.data!;
          },
        );
      },
    );
  }

  Future<Widget> _buildThumbnail(AssetEntity file, int index) async {
    final thumb = await file.thumbnailDataWithSize(
      const ThumbnailSize(200, 200),
    );

    return Stack(
      children: [
        Container(
          height: 300.h,
          width: 300.h,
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
          top: 6,
          right: 6,
          child: InkWell(
            onTap: () => onRemove(index),
            child: const CircleAvatar(
              backgroundColor: Colors.black54,
              radius: 14,
              child: Icon(
                FontAwesomeIcons.xmark,
                size: 16,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

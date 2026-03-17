import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/media_picker_helper.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class PickImage extends StatefulWidget {
  final ValueChanged<String?> onImageSelected;

  const PickImage({super.key, required this.onImageSelected});

  @override
  State<PickImage> createState() => _PickImageState();
}

class _PickImageState extends State<PickImage> {
  Uint8List? _imageBytes;

  Future<void> _pickProfileImage() async {
    final asset = await MediaPickerHelper.pickSingleImage(context);
    if (asset == null) return;

    final file = await asset.file;
    if (file == null) return;

    final bytes = await file.readAsBytes();

    const maxSizeInBytes = 5 * 1024 * 1024;
    if (bytes.lengthInBytes > maxSizeInBytes) {
      showSnackBar(context, 'Maximum allowed size is 5MB.');
      return;
    }
    setState(() {
      _imageBytes = bytes;
    });
    widget.onImageSelected(file.path);
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final double radius = w * 0.15;
    return SizedBox(
      width: radius * 2 + 20,
      height: radius * 2 + 20,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: radius + 3.h,
            child: CircleAvatar(
              radius: radius,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: _imageBytes != null
                  ? MemoryImage(_imageBytes!)
                  : const AssetImage('assets/image/default_photo.png')
                        as ImageProvider,
            ),
          ),
          Positioned(
            bottom: radius * 0.1,
            right: radius * 0.1,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: _pickProfileImage,
                child: Container(
                  height: radius * 0.65,
                  width: radius * 0.65,
                  decoration: BoxDecoration(
                    color: lightGreen,
                    border: Border.all(
                      color: Colors.white,
                      width: radius * 0.03,
                    ),
                    borderRadius: BorderRadius.circular(radius * 0.5),
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: radius * 0.4,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

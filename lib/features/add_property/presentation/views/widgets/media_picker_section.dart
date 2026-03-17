import 'dart:io';

import 'package:flutter/material.dart';
import 'package:property_management/core/widgets/media_picker_helper.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/show_selected_multi_images.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/media_picker_button.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/show_selected_single_image.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/show_selected_video.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

enum MediaPickerMode { multiImage, ownershipImageOnly, videoOnly }

class MediaPickerSection extends StatefulWidget {
  final MediaPickerMode mode;
  const MediaPickerSection({
    super.key,
    this.mode = MediaPickerMode.multiImage,
    this.onImagesSelected,
    this.onVideoSelected,
    this.onOwnershipImageSelected,
    this.maxNumberOfImage,
    this.minNumberOfImage,
  });
  final void Function(List<File>)? onImagesSelected;
  final void Function(File)? onVideoSelected;
  final void Function(File)? onOwnershipImageSelected;

  final int? maxNumberOfImage, minNumberOfImage;

  @override
  State<MediaPickerSection> createState() => _MediaPickerSectionState();
}

class _MediaPickerSectionState extends State<MediaPickerSection> {
  List<AssetEntity> selectedImages = [];
  AssetEntity? selectedVideo;
  AssetEntity? selectedSingleImage;

  Future<void> _pickFiles({
    int? maxNumberOfImage,
    int? minNumberOfImage,
  }) async {
    switch (widget.mode) {
      case MediaPickerMode.ownershipImageOnly:
        final image = await MediaPickerHelper.pickSingleImage(context);
        if (image != null) {
          setState(() => selectedSingleImage = image);
          if (widget.onOwnershipImageSelected != null) {
            final file = await image.file;
            if (file != null) widget.onOwnershipImageSelected!(file);
          }
        }
        break;

      case MediaPickerMode.videoOnly:
        final video = await MediaPickerHelper.pickSingleVideo(context);
        if (video != null) {
          setState(() => selectedVideo = video);
          if (widget.onVideoSelected != null) {
            final file = await video.file;
            if (file != null) widget.onVideoSelected!(file);
          }
        }
        break;

      case MediaPickerMode.multiImage:
        final images = await MediaPickerHelper.pickMultiImages(
          context,
          maxNumberOfImage: maxNumberOfImage ?? 9,
          minNumberOfImage: minNumberOfImage ?? 3,
        );
        setState(() => selectedImages = images);
        if (widget.onImagesSelected != null) {
          final files = await Future.wait(
            images.map((img) async => (await img.file)!).toList(),
          );
          widget.onImagesSelected!(files);
        }
        break;
    }
  }

  void _removeImageAt(int index) {
    setState(() => selectedImages.removeAt(index));
  }

  void _removeVideo() {
    setState(() => selectedVideo = null);
  }

  void _removeSingleImage() {
    setState(() => selectedSingleImage = null);
  }

  @override
  Widget build(BuildContext context) {
    String getLabel(MediaPickerMode mode) {
      switch (mode) {
        case MediaPickerMode.ownershipImageOnly:
          return 'Upload Ownership Image';
        case MediaPickerMode.videoOnly:
          return 'Select Video';
        case MediaPickerMode.multiImage:
          return 'Select Images';
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        MediaPickerButton(
          onPressed: () => _pickFiles(
            maxNumberOfImage: widget.maxNumberOfImage,
            minNumberOfImage: widget.minNumberOfImage,
          ),
          label: getLabel(widget.mode),
        ),
        SizedBox(height: 20.h),
        if (selectedImages.isNotEmpty)
          ShowSelectedMultiImages(
            images: selectedImages,
            onRemove: _removeImageAt,
          ),
        if (selectedVideo != null)
          ShowSelectedVideo(video: selectedVideo!, onRemove: _removeVideo),
        if (selectedSingleImage != null)
          ShowSelectedSingleImage(
            image: selectedSingleImage!,
            onRemove: _removeSingleImage,
          ),
      ],
    );
  }
}

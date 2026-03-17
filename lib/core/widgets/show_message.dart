import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

void showLimitMessage(BuildContext context, AssetEntity asset) {
  final isImage = asset.type == AssetType.image;
  final msg = isImage
      ? 'You have exceeded the limit of choosing images.'
      : 'You have exceeded the limit of choosing video.';
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
}

void showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message,
        style: Styles.styleRegular14.copyWith(color: Colors.white),
      ),
      duration: Duration(seconds: 3),
      backgroundColor: darkGreen,
      showCloseIcon: true,
      padding: EdgeInsets.only(left: 8.h),
      shape: BoxBorder.all(color: Colors.white),
    ),
  );
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

class MediaPickerHelper {
  static Future<bool> _requestPermission(
    BuildContext context, {
    bool isVideo = false,
  }) async {
    if (Platform.isAndroid) {
      if (isVideo) {
        if (await Permission.videos.isDenied) {
          final status = await Permission.videos.request();
          if (!status.isGranted) {
            showSnackBar(context, 'Please allow access to videos.');
            return false;
          }
        }
        return true;
      } else {
        if (await Permission.photos.isDenied) {
          final status = await Permission.photos.request();
          if (!status.isGranted) {
            showSnackBar(context, 'Please allow access to photos.');
            return false;
          }
        }
        return true;
      }
    } else if (Platform.isIOS) {
      final status = await Permission.photos.request();
      return status.isGranted;
    }
    return false;
  }

  static Future<AssetEntity?> pickSingleImage(BuildContext context) async {
    final status = await Permission.photos.request();
    if (!status.isGranted) {
      if (status.isPermanentlyDenied) openAppSettings();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please allow access to images.')),
      );
      return null;
    }
    final result = await AssetPicker.pickAssets(
      context,
      pickerConfig: AssetPickerConfig(
        maxAssets: 1,
        requestType: RequestType.image,
      ),
    );
    return result?.isNotEmpty == true ? result!.first : null;
  }

  static Future<AssetEntity?> pickSingleVideo(BuildContext context) async {
    if (!await _requestPermission(context, isVideo: true)) return null;
    final result = await AssetPicker.pickAssets(
      context,
      pickerConfig: AssetPickerConfig(
        maxAssets: 1,
        requestType: RequestType.video,
        themeColor: Colors.teal,
        filterOptions: FilterOptionGroup(
          videoOption: FilterOption(
            durationConstraint: DurationConstraint(
              min: Duration(seconds: 1),
              max: Duration(minutes: 5),
            ),
          ),
          orders: [
            const OrderOption(type: OrderOptionType.updateDate, asc: false),
          ],
        ),
      ),
    );
    if (result?.isNotEmpty == true) {
      final asset = result!.first;
      final file = await asset.file;
      if (file != null) {
        final sizeInBytes = await file.length();
        final sizeInMB = sizeInBytes / (1024 * 1024);
        if (sizeInMB > 16) {
          showSnackBar(context, 'Video size must be less than 16MB.');
          return null;
        }
      }
      return asset;
    }
    return null;
  }

  static Future<List<AssetEntity>> pickMultiImages(
    BuildContext context, {
    required int maxNumberOfImage,
    required int minNumberOfImage,
  }) async {
    if (!await _requestPermission(context)) return [];
    final result = await AssetPicker.pickAssets(
      context,
      pickerConfig: AssetPickerConfig(
        maxAssets: maxNumberOfImage,
        requestType: RequestType.image,
        themeColor: Colors.teal,
        filterOptions: FilterOptionGroup(
          imageOption: const FilterOption(),
          videoOption: FilterOption(
            durationConstraint: DurationConstraint(
              min: Duration(seconds: 1),
              max: Duration(seconds: 5),
            ),
          ),
          orders: [
            const OrderOption(type: OrderOptionType.updateDate, asc: false),
          ],
        ),
      ),
    );
    if (result == null || result.isEmpty) {
      showSnackBar(context, 'Please select photos');
      return [];
    }
    final images = result.where((e) => e.type == AssetType.image).toList();
    if (images.length < minNumberOfImage) {
      showSnackBar(
        context,
        'At least $minNumberOfImage photos must be selected',
      );
      return [];
    }
    if (images.length > maxNumberOfImage) {
      showSnackBar(context, 'Maximum size of images is $maxNumberOfImage');
      return [];
    }
    return images;
  }
}

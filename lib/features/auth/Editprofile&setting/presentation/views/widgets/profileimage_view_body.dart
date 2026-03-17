// features/auth/Editprofile&setting/presentation/views/widgets/profileimage_view_body.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/manager/cubit/profile_cubit.dart';

class ProfileimageViewBody extends StatefulWidget {
  final String imageurl;
  const ProfileimageViewBody({super.key, required this.imageurl});

  @override
  State<ProfileimageViewBody> createState() => _ProfileimageViewBodyState();
}

class _ProfileimageViewBodyState extends State<ProfileimageViewBody> {
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });

      context.read<ProfileCubit>().saveLocalProfilePic(pickedFile);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, -55.h),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(55.h),
            child: _selectedImage != null
                ? Image.file(
                    _selectedImage!,
                    height: 110.h,
                    width: 110.h,
                    fit: BoxFit.cover,
                  )
                : Image.network(
                    widget.imageurl,
                    height: 110.h,
                    width: 110.h,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 110.h,
                      width: 110.h,
                      color: Colors.grey.shade300,
                      child: Icon(Icons.person, size: 50.h, color: Colors.grey),
                    ),
                  ),
          ),
          Container(
            height: 110.h,
            width: 110.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(55.h),
              border: Border.all(color: appTheme.whiteCustom, width: 4.h),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 30.h,
                width: 30.h,
                decoration: BoxDecoration(
                  color: appTheme.colorFF4D6A,
                  borderRadius: BorderRadius.circular(15.h),
                ),
                child: Center(
                  child: Text(
                    '+',
                    style: TextStyleHelper.instance.title20Bold.copyWith(
                      height: 1.25,
                      fontWeight: FontWeight.w600,
                    ),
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

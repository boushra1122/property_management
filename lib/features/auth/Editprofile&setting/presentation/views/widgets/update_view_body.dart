// features/auth/Editprofile&setting/presentation/views/widgets/update_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/manager/cubit/profile_cubit.dart';

class UpdateViewBody extends StatelessWidget {
  const UpdateViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.h, 0, 24.h, 24.h),
      child: GestureDetector(
        onTap: () {
          context.read<ProfileCubit>().updateProfile(
            image: context.read<ProfileCubit>().profilepic,
          );
        },
        child: Container(
          height: 36.h,
          decoration: BoxDecoration(
            color: appTheme.colorFF4D6A,
            border: Border.all(color: appTheme.blackCustom),
            borderRadius: BorderRadius.circular(18.h),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Update',
                textAlign: TextAlign.center,
                style: TextStyleHelper.instance.body12.copyWith(
                  height: 1.25,
                  color: appTheme.whiteCustom,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 8.h),
              Icon(Icons.update, color: appTheme.whiteCustom),
            ],
          ),
        ),
      ),
    );
  }
}

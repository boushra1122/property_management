// features/auth/Editprofile&setting/presentation/views/widgets/editprofileform_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/manager/cubit/profile_cubit.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/dropdownbirthdate_view_body.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/dropdowngender_view_body.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/dropdownlocation_view_body.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/formfield_view_body.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/numberfield_view_body.dart';

class EditprofileformViewBody extends StatefulWidget {
  const EditprofileformViewBody({super.key});

  @override
  State<EditprofileformViewBody> createState() =>
      _EditprofileformViewBodyState();
}

class _EditprofileformViewBodyState extends State<EditprofileformViewBody> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<ProfileCubit>();
    cubit.profileshow();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final cubit = context.read<ProfileCubit>();

        if (state is ProfileFailure) {
          return Center(child: Text(state.errMessage));
        }

        return Padding(
          padding: EdgeInsets.fromLTRB(24.h, 0, 24.h, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit Profile',
                style: TextStyleHelper.instance.headline25Bold.copyWith(
                  height: 1.24,
                  fontWeight: FontWeight.w500,
                  color: appTheme.colorFF4D6A,
                ),
              ),
              SizedBox(height: 24.h),

              FormFieldViewBody(
                label: 'First Name',
                controller: cubit.firstNameController,
              ),
              SizedBox(height: 16.h),

              FormFieldViewBody(
                label: 'Last Name',
                controller: cubit.lastNameController,
              ),
              SizedBox(height: 16.h),

              FormFieldViewBody(label: 'Job', controller: cubit.jobController),
              SizedBox(height: 16.h),

              NumberfieldViewBody(controller: cubit.phoneController),
              SizedBox(height: 16.h),

              DropdownbirthdateViewBody(
                value: cubit.selectedBirthYear,
                onSelected: (value) {
                  cubit.selectedBirthYear = value;
                  setState(() {});
                },
              ),
              SizedBox(height: 16.h),

              DropdowngenderViewBody(
                value: cubit.selectedGender,
                onSelected: (value) {
                  cubit.selectedGender = value;
                  setState(() {});
                },
                function: () {},
              ),
              SizedBox(height: 16.h),

              FormFieldViewBody(
                label: 'Street',
                controller: cubit.streetController,
              ),
              SizedBox(height: 16.h),

              DropdownLocationViewBody(
                cityValue: cubit.selectedCity,
                cityOnSelected: (value) {
                  cubit.selectedCity = value;

                  setState(() {});
                },
              ),
              SizedBox(height: 24.h),
            ],
          ),
        );
      },
    );
  }
}

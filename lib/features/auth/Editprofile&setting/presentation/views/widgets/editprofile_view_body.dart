// features/auth/Editprofile&setting/presentation/views/widgets/editprofile_view_body.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/features/auth/Editprofile&setting/data/model/profilemodel.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/manager/cubit/profile_cubit.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/changeemailorpassword_view_body.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/editprofileform_view_body.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/editprofileheader_view_body.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/profileimage_view_body.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/update_view_body.dart';
import 'package:property_management/features/home/presentation/views/widgets/zoom_drawer_page.dart';

class EditProfileViewBody extends StatelessWidget {
  final User profileuser;
  const EditProfileViewBody({super.key, required this.profileuser});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is EditProfileSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Profile updated successfully")),
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => ZoomDrawerPage()),
          );
        } else if (state is EditProfileFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errMessage)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const EditprofileheaderViewBody(),
                ProfileimageViewBody(imageurl: "${profileuser.image}"),
                EditprofileformViewBody(),
                state is EditProfileLoading
                    ? SpinKitFadingCircle(color: lightGreen)
                    : UpdateViewBody(),
                ChangeemailorpasswordViewBody(),
              ],
            ),
          ),
        );
      },
    );
  }
}

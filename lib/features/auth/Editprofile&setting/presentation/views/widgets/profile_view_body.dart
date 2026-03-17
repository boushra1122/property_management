// features/auth/Editprofile&setting/presentation/views/widgets/profile_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/manager/cubit/profile_cubit.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/profilebody_view_body.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/profileheader_view_body.dart';

class ProfileViewBody extends StatefulWidget {
  const ProfileViewBody({super.key});

  @override
  State<ProfileViewBody> createState() => _ProfileViewBodyState();
}

class _ProfileViewBodyState extends State<ProfileViewBody> {
  @override
  void initState() {
    super.initState();

    context.read<ProfileCubit>().profileshow();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errMessage)));
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: SpinKitFadingCircle(color: lightGreen));
          } else if (state is ProfileSuccess) {
            final user = state.profileuser;
            return SingleChildScrollView(
              child: Column(
                children: [
                  ProfileheaderViewBody(),
                  ProfilebodyViewBody(
                    email: '${user.email}',
                    location: "${user.city!.state} , ${user.city!.name} , ${user.street}",
                    phone: "${user.contactPhone}",
                    birthDate: "${user.birthDate}",
                    name: "${user.firstName} ${user.lastName}",
                    jobTitle: "${user.job}",
                    profileuser: user,
                  ),
                ],
              ),
            );
          } else {
            return const Center(child: Text("No profile data"));
          }
        },
      ),
    );
  }
}

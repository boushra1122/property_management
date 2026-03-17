// features/auth/Editprofile&setting/presentation/views/editprofile_view.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core1/api/dio_consumer.dart';
import 'package:property_management/features/auth/Editprofile&setting/data/model/profilemodel.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/widgets/editprofile_view_body.dart';
import 'package:property_management/features/guide/presentation/manager/cubit/states_cubit.dart';

class EditprofileView extends StatelessWidget {
  final User profileuser;
  const EditprofileView({super.key, required this.profileuser});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => StatesCubit(DioConsumer(dio: Dio())),
      child: EditProfileViewBody(profileuser: profileuser),
    );
  }
}

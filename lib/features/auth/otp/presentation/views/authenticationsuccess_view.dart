// features/auth/otp/presentation/views/authenticationsuccess_view.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:property_management/core1/api/dio_consumer.dart';
import 'package:property_management/features/auth/otp/presentation/manager/otp/cubit/otp_cubit.dart';
import 'package:property_management/features/auth/otp/presentation/views/widgets/authentication_success_view_body.dart';

class AuthenticationsuccessView extends StatelessWidget {
  final Function(BuildContext) onNext;
  const AuthenticationsuccessView({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OtpCubit(DioConsumer(dio: Dio())),
      child: AuthenticationSuccessViewBody(onNext: onNext),
    );
  }
}

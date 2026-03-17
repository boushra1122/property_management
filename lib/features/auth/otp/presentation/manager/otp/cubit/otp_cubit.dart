// features/auth/otp/presentation/manager/otp/cubit/otp_cubit.dart
// ignore_for_file: public_member_api_docs, sort_constructors_first, unused_local_variable

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  final ApiConsumer api;
  String? email;

  final List<TextEditingController> controllers = List.generate(
    5,
    (_) => TextEditingController(),
  );

  OtpCubit(this.api) : super(OtpInitial());
  String get getOtpCode =>
      controllers.map((controller) => controller.text).join('');
  void setEmail(String value) {
    email = value;
  }

  void resetControllers() {
    for (final controller in controllers) {
      controller.clear();
    }
  }

  @override
  Future<void> close() {
    for (var controller in controllers) {
      controller.dispose();
    }
    return super.close();
  }

  verifyemail() async {
    try {
      emit(OtpLoading());
      final otpCodeValue = controllers
          .map((controller) => controller.text)
          .join('');

      final response = await api.post(
        EndPoints.verifyEmail,
        data: {ApiKey.otp: otpCodeValue, ApiKey.email: email},
        requiresToken: false,
      );
      emit(OtpSuccess());
    } on ServerException catch (e) {
      emit(OtpFailure(errMessage: e.errModel.errorMessage));
    }
  }

  resendotp() async {
    try {
      emit(ResendOtpLoading());
      final response = await api.post(
        EndPoints.resendOtp,
        data: {ApiKey.email: email},
        requiresToken: false,
      );
      emit(ResendOtpSuccess());
    } on ServerException catch (e) {
      emit(OtpFailure(errMessage: e.errModel.errorMessage));
    }
  }
}

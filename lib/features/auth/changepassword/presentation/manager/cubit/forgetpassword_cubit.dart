// features/auth/changepassword/presentation/manager/cubit/forgetpassword_cubit.dart
// ignore_for_file: public_member_api_docs, sort_constructors_first, unused_local_variable
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';

part 'forgetpassword_state.dart';

class ForgetpasswordCubit extends Cubit<ForgetpasswordState> {
  ApiConsumer api;
  String? code;
  String? email;
  final TextEditingController newpassword = TextEditingController();
  final TextEditingController confirmpasseord = TextEditingController();
  final TextEditingController otpcode = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  void setEmail(String value) {
    email = value;
  }

  ForgetpasswordCubit(this.api) : super(ForgetpasswordInitial());

  void resetEmail() {
    emailController.clear();
  }

  void resetPasswordFields() {
    newpassword.clear();
    confirmpasseord.clear();
    otpcode.clear();
  }

  @override
  Future<void> close() {
    emailController.dispose();
    newpassword.dispose();
    confirmpasseord.dispose();
    return super.close();
  }

  forgetpassword() async {
    try {
      emit(ForgetpasswordLoading());
      final response = await api.post(
        EndPoints.forget,
        data: {ApiKey.email: emailController.text.trim()},
        requiresToken: false,
      );
      emit(ForgetpasswordSuccess());
    } on ServerException catch (e) {
      emit(ForgetpasswordFailure(errMessage: e.errModel.errorMessage));
    }
  }

  resetpassword() async {
    try {
      emit(CreatpasswordLoading());
      final response = await api.post(
        EndPoints.reset,
        data: {
          ApiKey.email: email,
          ApiKey.newPassword: newpassword.text.trim(),
          ApiKey.confirmPassword: confirmpasseord.text.trim(),
          ApiKey.otp: otpcode.text.trim(),
        },
        requiresToken: false,
      );
      emit(CreatpasswordSuccess());
    } on ServerException catch (e) {
      emit(CreatpasswordFailure(errMessage: e.errModel.errorMessage));
    }
  }
}

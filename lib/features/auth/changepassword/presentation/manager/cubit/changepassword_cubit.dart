// features/auth/changepassword/presentation/manager/cubit/changepassword_cubit.dart
// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';

part 'changepassword_state.dart';

class ChangepasswordCubit extends Cubit<ChangepasswordState> {
  ApiConsumer api;
  final TextEditingController newpassword = TextEditingController();
  final TextEditingController confirmpasseord = TextEditingController();
  final TextEditingController currentpasseord = TextEditingController();
  ChangepasswordCubit(this.api) : super(ChangepasswordInitial());

  void resetPasswordFields() {
    newpassword.clear();
    confirmpasseord.clear();
    currentpasseord.clear();
  }

  @override
  Future<void> close() {
    currentpasseord.dispose();
    newpassword.dispose();
    confirmpasseord.dispose();
    return super.close();
  }

  changepassword() async {
    try {
      emit(ChangepasswordLoading());
      await api.post(
        EndPoints.changepassword,
        data: {
          ApiKey.newPassword: newpassword.text.trim(),
          ApiKey.newPasswordConfirmation: confirmpasseord.text.trim(),
          ApiKey.currentPassword: currentpasseord.text.trim(),
        },
        requiresToken: true,
        requiresLocale: true,
      );
      emit(ChangepasswordSuccess());
    } on ServerException catch (e) {
      emit(ChangepasswordFailure(errMessage: e.errModel.errorMessage));
    }
  }
}

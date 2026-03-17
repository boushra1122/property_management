// features/auth/changeemail/presentation/manager/cubit/changeemail_cubit.dart
// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';

part 'changeemail_state.dart';

class ChangeemailCubit extends Cubit<ChangeemailState> {
  ApiConsumer api;
  final TextEditingController newEmail = TextEditingController();
  final TextEditingController currentpassword = TextEditingController();
  ChangeemailCubit(this.api) : super(ChangeemailInitial());

  void resetEmailFields() {
    newEmail.clear();
    currentpassword.clear();
  }

  @override
  Future<void> close() {
    newEmail.dispose();
    currentpassword.dispose();
    return super.close();
  }

  changeemail() async {
    try {
      emit(ChangeemailLoading());
      await api.post(
        EndPoints.updateemail,
        data: {
          ApiKey.newEmail: newEmail.text.trim(),
          ApiKey.currentPassword: currentpassword.text.trim(),
        },
        requiresLocale: false,
        requiresToken: true,
      );
      emit(ChangeemailSuccess());
    } on ServerException catch (e) {
      emit(ChangeemailFailure(errMessage: e.errModel.errorMessage));
    }
  }
}

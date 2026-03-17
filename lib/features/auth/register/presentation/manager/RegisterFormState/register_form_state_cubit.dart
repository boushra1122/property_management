import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'register_form_state_state.dart';

class RegisterFormStateCubit extends Cubit<RegisterFormStateState> {
  RegisterFormStateCubit()
      : super(
          RegisterFormStateState(
            firstName: TextEditingController(),
            lastName: TextEditingController(),
            email: TextEditingController(),
            password: TextEditingController(),
            passwordConfirmation: TextEditingController(),
            phone: TextEditingController(),
            job: TextEditingController(),
            street: TextEditingController(),
          ),
        );

  int? selectedStateId;

  void selectGender(String gender) => emit(state.copyWith(gender: gender));

  void selectCity(int cityId, String cityName) =>
      emit(state.copyWith(cityId: cityId, cityName: cityName));

  void selectState(String stateName, int cityId) {
    selectedStateId = cityId;
    emit(state.copyWith(stateName: stateName, cityId: cityId));
  }

  void setImage(String? path) => emit(state.copyWith(image: path));

  void disposeControllers() {
    state.firstName.dispose();
    state.lastName.dispose();
    state.email.dispose();
    state.password.dispose();
    state.passwordConfirmation.dispose();
    state.phone.dispose();
    state.job.dispose();
    state.street.dispose();
  }
}
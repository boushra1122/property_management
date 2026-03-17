import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core1/errors/exception.dart';
import 'package:property_management/features/auth/register/data/models/register_model.dart';
import 'package:property_management/features/auth/register/data/repo/register_repo.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterRepo repo;
  RegisterCubit(this.repo) : super(RegisterInitial());

  Future<void> postRegister(RegisterModel request) async {
    emit(RegisterLoading());
    try {
      await repo.register(request);
      emit(RegisterSuccess());
    } catch (e) {
      if (e is ServerException) {
        emit(RegisterFailure(errorMessage: e.errModel.errorMessage));
      } else {
        emit(RegisterFailure(errorMessage: 'Unexpected error'));
      }
    }
  }
}

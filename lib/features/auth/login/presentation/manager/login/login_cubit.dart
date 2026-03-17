import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core1/errors/exception.dart';
import 'package:property_management/features/auth/login/data/model/login_model.dart';
import 'package:property_management/features/auth/login/data/repo/login_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo repo;

  LoginCubit(this.repo) : super(LoginInitial());

  Future<void> postLogin(LoginModel request) async {
    emit(LoginLoading());
    try {
      await repo.login(request);
      emit(LoginSuccess());
    } catch (e) {
      if (e is ServerException) {
        emit(LoginFailure(errorMessage: e.errModel.errorMessage));
      } else {
        emit(LoginFailure(errorMessage: 'Unexpected error'));
      }
    }
  }
}

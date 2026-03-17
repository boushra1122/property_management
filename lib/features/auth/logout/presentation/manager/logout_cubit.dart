import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core1/errors/exception.dart';
import 'package:property_management/features/auth/logout/data/logout_repo.dart';

part 'logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  final LogoutRepo repo;
  LogoutCubit(this.repo) : super(LogoutInitial());

  Future<void> postLogout() async {
    emit(LogoutLoading());
    try {
      await repo.logout();
      emit(LogoutSuccess());
    } catch (e) {
      if (e is ServerException) {
        emit(LogoutFailure(errorMessage: e.errModel.errorMessage));
      } else {
        emit(LogoutFailure(errorMessage: 'Unexpected error'));
      }
    }
  }
}

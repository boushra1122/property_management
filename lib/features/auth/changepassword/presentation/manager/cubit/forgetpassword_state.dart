// features/auth/changepassword/presentation/manager/cubit/forgetpassword_state.dart
part of 'forgetpassword_cubit.dart';

sealed class ForgetpasswordState extends Equatable {
  const ForgetpasswordState();

  @override
  List<Object> get props => [];
}

final class ForgetpasswordInitial extends ForgetpasswordState {}

final class ForgetpasswordSuccess extends ForgetpasswordState {}

final class ForgetpasswordLoading extends ForgetpasswordState {}

final class ForgetpasswordFailure extends ForgetpasswordState {
  final String errMessage;

  const ForgetpasswordFailure({required this.errMessage});
}

final class CreatpasswordSuccess extends ForgetpasswordState {}

final class CreatpasswordLoading extends ForgetpasswordState {}

final class CreatpasswordFailure extends ForgetpasswordState {
  final String errMessage;

  const CreatpasswordFailure({required this.errMessage});
}

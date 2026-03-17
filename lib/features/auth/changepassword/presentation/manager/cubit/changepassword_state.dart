// features/auth/changepassword/presentation/manager/cubit/changepassword_state.dart
part of 'changepassword_cubit.dart';

sealed class ChangepasswordState extends Equatable {
  const ChangepasswordState();

  @override
  List<Object> get props => [];
}

final class ChangepasswordInitial extends ChangepasswordState {}

final class ChangepasswordSuccess extends ChangepasswordState {}

final class ChangepasswordLoading extends ChangepasswordState {}

final class ChangepasswordFailure extends ChangepasswordState {
  final String errMessage;

  const ChangepasswordFailure({required this.errMessage});
}

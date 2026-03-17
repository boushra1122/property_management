// features/auth/changeemail/presentation/manager/cubit/changeemail_state.dart
part of 'changeemail_cubit.dart';

sealed class ChangeemailState extends Equatable {
  const ChangeemailState();

  @override
  List<Object> get props => [];
}

final class ChangeemailInitial extends ChangeemailState {}

final class ChangeemailSuccess extends ChangeemailState {}

final class ChangeemailLoading extends ChangeemailState {}

final class ChangeemailFailure extends ChangeemailState {
  final String errMessage;

  const ChangeemailFailure({required this.errMessage});
}

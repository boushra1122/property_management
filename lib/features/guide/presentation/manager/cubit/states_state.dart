// features/guide/presentation/manager/cubit/states_state.dart
part of 'states_cubit.dart';

sealed class StatesState extends Equatable {
  const StatesState();

  @override
  List<Object> get props => [];
}

final class StatesInitial extends StatesState {}

final class StatesSuccess extends StatesState {
  final List<States> statesList;

  StatesSuccess({required this.statesList});
}

final class StatesLoading extends StatesState {}

final class StatesFailure extends StatesState {
  final String errMessage;

  StatesFailure({required this.errMessage});
}

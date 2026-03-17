part of 'state_cubit.dart';

sealed class StateState {}

final class StateInitial extends StateState {}

final class StateLoading extends StateState {}

final class StateSuccess extends StateState {
  final List<StateModel> states;
  StateSuccess(this.states);
}

final class StateFailure extends StateState {
  final String errorMessage;
  StateFailure(this.errorMessage);
}

part of 'my_properties_cubit.dart';

sealed class MyPropertiesState extends Equatable {
  const MyPropertiesState();

  @override
  List<Object> get props => [];
}

final class MyPropertiesInitial extends MyPropertiesState {}

class MyPropertiesLoading extends MyPropertiesState {}

class MyPropertiesSuccess extends MyPropertiesState {
  final MyPropertyResponse response;

  const MyPropertiesSuccess(this.response);
}

class MyPropertiesLoadingMore extends MyPropertiesState {
  final MyPropertyResponse currentResponse;

  const MyPropertiesLoadingMore(this.currentResponse);
}

class MyPropertiesFailure extends MyPropertiesState {
  final String errorMessage;

  const MyPropertiesFailure(this.errorMessage);
}

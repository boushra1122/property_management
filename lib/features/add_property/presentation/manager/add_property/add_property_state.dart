part of 'add_property_cubit.dart';

sealed class AddPropertyState extends Equatable {
  const AddPropertyState();

  @override
  List<Object> get props => [];
}

final class AddPropertyInitial extends AddPropertyState {}

class AddPropertyLoading extends AddPropertyState {}

class AddPropertySuccess extends AddPropertyState {
  final int propertyAddedId;

  const AddPropertySuccess({required this.propertyAddedId});
}

class AddPropertyFailure extends AddPropertyState {
  final String errorMessage;

  const AddPropertyFailure(this.errorMessage);
}

class AddPropertyWithOfficeLoading extends AddPropertyState {}

class AddPropertyWithOfficeSuccess extends AddPropertyState {}

class AddPropertyWithOfficeFailure extends AddPropertyState {
  final String errorMessage;

  const AddPropertyWithOfficeFailure(this.errorMessage);
}

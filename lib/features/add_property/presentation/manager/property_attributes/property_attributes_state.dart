part of 'property_attributes_cubit.dart';

sealed class PropertyAttributesState extends Equatable {
  const PropertyAttributesState();

  @override
  List<Object> get props => [];
}

final class PropertyAttributesInitial extends PropertyAttributesState {}

class PropertyAttributesLoading extends PropertyAttributesState {}

class PropertyAttributesSuccess extends PropertyAttributesState {
  final PropertyAttributesResponse response;

  const PropertyAttributesSuccess(this.response);
}

class PropertyAttributesFailure extends PropertyAttributesState {
  final String errorMessage;

  const PropertyAttributesFailure(this.errorMessage);
}

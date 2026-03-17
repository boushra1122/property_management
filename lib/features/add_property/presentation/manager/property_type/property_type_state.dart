part of 'property_type_cubit.dart';

sealed class PropertyTypeState extends Equatable {
  const PropertyTypeState();

  @override
  List<Object> get props => [];
}

final class PropertyTypeInitial extends PropertyTypeState {}

final class PropertyTypeLoading extends PropertyTypeState {}

final class PropertyTypeSuccess extends PropertyTypeState {
  final List<List<PropertyTypeModel>> propertyType;

  const PropertyTypeSuccess({required this.propertyType});
}

final class PropertyTypeFailure extends PropertyTypeState {
  final String errorMessage;
  const PropertyTypeFailure(this.errorMessage);
}

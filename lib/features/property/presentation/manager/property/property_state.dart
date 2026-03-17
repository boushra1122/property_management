part of 'property_cubit.dart';

sealed class PropertyState extends Equatable {
  const PropertyState();

  @override
  List<Object> get props => [];
}

final class PropertyInitial extends PropertyState {}

final class PropertyLoading extends PropertyState {}

final class PropertySuccess extends PropertyState {
  final List<PropertiesModel> properties;
  const PropertySuccess(this.properties);
}

final class PropertyFailure extends PropertyState {
  final String errorMessage;
  const PropertyFailure(this.errorMessage);
}

final class PropertyLoadingMore extends PropertyState {
  final List<PropertiesModel> currentProperties;
  const PropertyLoadingMore(this.currentProperties);

  @override
  List<Object> get props => [currentProperties];
}

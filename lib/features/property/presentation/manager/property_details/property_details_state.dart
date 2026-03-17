part of 'property_details_cubit.dart';

sealed class PropertyDetailsState extends Equatable {
  const PropertyDetailsState();

  @override
  List<Object> get props => [];
}

final class PropertyDetailsInitial extends PropertyDetailsState {}

final class PropertyDetailsLoading extends PropertyDetailsState {}

final class PropertyDetailsSuccess extends PropertyDetailsState {
  final PropertyDetailsModel propertyDetails;
  const PropertyDetailsSuccess(this.propertyDetails);
}

final class PropertyDetailsFailure extends PropertyDetailsState {
  final String errorMessage;
  const PropertyDetailsFailure(this.errorMessage);
}

final class PropertySimilarLoading extends PropertyDetailsState {}

final class PropertySimilarSuccess extends PropertyDetailsState {
  final List<PropertiesModel> property;
  const PropertySimilarSuccess(this.property);
}

final class PropertySimilarFailure extends PropertyDetailsState {
  final String errorMessage;
  const PropertySimilarFailure(this.errorMessage);
}

final class PropertySimilarLoadingMore extends PropertyDetailsState {
  final List<PropertiesModel> currentProperties;
  const PropertySimilarLoadingMore(this.currentProperties);

  @override
  List<Object> get props => [currentProperties];
}

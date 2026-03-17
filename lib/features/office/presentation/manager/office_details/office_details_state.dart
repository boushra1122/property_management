part of 'office_details_cubit.dart';

sealed class OfficeDetailsState extends Equatable {
  const OfficeDetailsState();

  @override
  List<Object> get props => [];
}

final class OfficeDetailsInitial extends OfficeDetailsState {}

final class OfficeDetailsLoading extends OfficeDetailsState {}

final class OfficeDetailsSuccess extends OfficeDetailsState {
  final OfficeDetailsModel officeDetails;
  const OfficeDetailsSuccess(this.officeDetails);
}

final class OfficeDetailsFailure extends OfficeDetailsState {
  final String errorMessage;
  const OfficeDetailsFailure(this.errorMessage);
}

final class PropertyByOfficeLoading extends OfficeDetailsState {}

final class PropertyByOfficeSuccess extends OfficeDetailsState {
  final List<PropertiesModel> property;
  const PropertyByOfficeSuccess(this.property);
}

final class PropertyByOfficeFailure extends OfficeDetailsState {
  final String errorMessage;
  const PropertyByOfficeFailure(this.errorMessage);
}

final class PropertyByOfficeLoadingMore extends OfficeDetailsState {
  final List<PropertiesModel> currentProperties;
  const PropertyByOfficeLoadingMore(this.currentProperties);

  @override
  List<Object> get props => [currentProperties];
}

final class RatingLoading extends OfficeDetailsState {}

final class RatingSuccess extends OfficeDetailsState {}

final class RatingFailure extends OfficeDetailsState {
  final String errorMessage;
  const RatingFailure(this.errorMessage);
}

final class UnRatingLoading extends OfficeDetailsState {}

final class UnRatingSuccess extends OfficeDetailsState {}

final class UnRatingFailure extends OfficeDetailsState {
  final String errorMessage;
  const UnRatingFailure(this.errorMessage);
}

part of 'home_cubit.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

final class HomeInitial extends HomeState {}

final class PropertyReelsLoading extends HomeState {}

final class PropertyReelsSuccess extends HomeState {
  final List<PropertiesReelsModel> properties;
  const PropertyReelsSuccess(this.properties);
}

final class PropertyReelsFailure extends HomeState {
  final String errorMessage;
  const PropertyReelsFailure(this.errorMessage);
}

final class PropertyReelsLoadingMore extends HomeState {
  final List<PropertiesReelsModel> currentProperties;
  const PropertyReelsLoadingMore(this.currentProperties);

  @override
  List<Object> get props => [currentProperties];
}

part of 'city_cubit.dart';

sealed class CityState {}

final class CityInitial extends CityState {}

final class CityLoading extends CityState {}

final class CitySuccess extends CityState {
  final List<CityModel> city;
  CitySuccess(this.city);
}

final class CityFailure extends CityState {
  final String errorMessage;
  CityFailure(this.errorMessage);
}

final class CityLoadingMore extends CityState {
  final List<CityModel> currentCities;
  CityLoadingMore(this.currentCities);
}

// features/guide/presentation/manager/cubit/guide_state.dart
// ignore_for_file: must_be_immutable

part of 'guide_cubit.dart';

sealed class GuideState extends Equatable {
  const GuideState();

  @override
  List<Object> get props => [];
}

final class GuideInitial extends GuideState {}

final class GuideSuccess extends GuideState {
  final List<Cities> cities;

  GuideSuccess({required this.cities});
}

final class GuideFailure extends GuideState {
  final String errMessage;

  GuideFailure({required this.errMessage});
}

final class GuideLoading extends GuideState {}

final class GuideDetailInitial extends GuideState {}

final class GuideDetailSuccess extends GuideState {
  City? cityDetail;
  GuideDetailSuccess({required this.cityDetail});
}

final class GuideDetailFailure extends GuideState {
  final String errMessage;

  GuideDetailFailure({required this.errMessage});
}

final class GuideDetailLoading extends GuideState {}

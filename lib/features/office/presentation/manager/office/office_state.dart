part of 'office_cubit.dart';

sealed class OfficeState extends Equatable {
  const OfficeState();

  @override
  List<Object> get props => [];
}

final class OfficeInitial extends OfficeState {}

final class OfficeLoading extends OfficeState {}

final class OfficeSuccess extends OfficeState {
  final List<OfficeModel> office;
  const OfficeSuccess(this.office);
}

final class OfficeFailure extends OfficeState {
  final String errorMessage;
  const OfficeFailure(this.errorMessage);
}

final class OfficeLoadingMore extends OfficeState {
  final List<OfficeModel> currentOffices;
  const OfficeLoadingMore(this.currentOffices);

  @override
  List<Object> get props => [currentOffices];
}

final class OfficeMapLoading extends OfficeState {}

final class OfficeMapSuccess extends OfficeState {
  final List<OfficeMapModel> office;
  const OfficeMapSuccess(this.office);
}

final class OfficeMapFailure extends OfficeState {
  final String errorMessage;
  const OfficeMapFailure(this.errorMessage);
}

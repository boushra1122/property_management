part of 'office_filter_cubit.dart';

class OfficeFilterState extends Equatable {
  final int? stateId;
  final int? cityId;
  final double minRate;
  final double maxRate;
  final String sortColumn;
  final String sortDirection;

  const OfficeFilterState({
    this.stateId,
    this.cityId,
    this.minRate = 0,
    this.maxRate = 5,
    this.sortColumn = 'rate',
    this.sortDirection = 'desc',
  });

  OfficeFilterState copyWith({
    int? stateId,
    int? cityId,
    double? minRate,
    double? maxRate,
    String? sortColumn,
    String? sortDirection,
  }) {
    return OfficeFilterState(
      stateId: stateId ?? this.stateId,
      cityId: cityId ?? this.cityId,
      minRate: minRate ?? this.minRate,
      maxRate: maxRate ?? this.maxRate,
      sortColumn: sortColumn ?? this.sortColumn,
      sortDirection: sortDirection ?? this.sortDirection,
    );
  }

  @override
  List<Object?> get props => [
    stateId,
    cityId,
    minRate,
    maxRate,
    sortColumn,
    sortDirection,
  ];
}

final class FilterInitial extends OfficeFilterState {}

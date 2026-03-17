class OfficeFilterOptions {
  final int? stateId;
  final int? cityId;
  final double? minRate;
  final double? maxRate;
  final String column;
  final String direction;

  const OfficeFilterOptions({
    this.stateId,
    this.cityId,
    this.minRate,
    this.maxRate,
    this.column = 'rate',
    this.direction = 'desc',
  });

  Map<String, dynamic> toQueryParams({int? page}) {
    return {
      if (stateId != null) 'state_id': stateId,
      if (cityId != null) 'city_id': cityId,
      if (minRate != null) 'min_rate': minRate,
      if (maxRate != null) 'max_rate': maxRate,
      'column': column,
      'direction': direction,
      if (page != null) 'page': page,
    };
  }

  OfficeFilterOptions copyWith({
    int? stateId,
    int? cityId,
    double? minRate,
    double? maxRate,
    String? column,
    String? direction,
  }) {
    return OfficeFilterOptions(
      stateId: stateId ?? this.stateId,
      cityId: cityId ?? this.cityId,
      minRate: minRate ?? this.minRate,
      maxRate: maxRate ?? this.maxRate,
      column: column ?? this.column,
      direction: direction ?? this.direction,
    );
  }
}

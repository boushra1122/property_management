part of 'property_filter_cubit.dart';

class PropertyFilterState extends Equatable {
  final int? stateId;
  final int? cityId;
  final String? procedureType;
  final String? ownershipType;
  final String? currency;
  final String? sortColumn;
  final String? sortDirection;
  final String? priceMin;
  final String? priceMax;
  final String? areaMin;
  final String? areaMax;

  const PropertyFilterState({
    this.stateId,
    this.cityId,
    this.procedureType,
    this.ownershipType,
    this.currency,
    this.sortColumn,
    this.sortDirection,
    this.priceMin,
    this.priceMax,
    this.areaMin,
    this.areaMax,
  });

  PropertyFilterState copyWith({
    int? stateId,
    int? cityId,
    String? procedureType,
    String? ownershipType,
    String? currency,
    String? sortColumn,
    String? sortDirection,
    String? priceMin,
    String? priceMax,
    String? areaMin,
    String? areaMax,
  }) {
    return PropertyFilterState(
      stateId: stateId ?? this.stateId,
      cityId: cityId ?? this.cityId,
      procedureType: procedureType ?? this.procedureType,
      ownershipType: ownershipType ?? this.ownershipType,
      currency: currency ?? this.currency,
      sortColumn: sortColumn ?? this.sortColumn,
      sortDirection: sortDirection ?? this.sortDirection,
      priceMin: priceMin ?? this.priceMin,
      priceMax: priceMax ?? this.priceMax,
      areaMin: areaMin ?? this.areaMin,
      areaMax: areaMax ?? this.areaMax,
    );
  }

  PropertyFilterOptions toOptions(int? currentTypeId) {
    double? toDouble(String? text) {
      if (text == null || text.trim().isEmpty) return null;
      return double.tryParse(text.trim());
    }

    return PropertyFilterOptions(
      propertyTypeId: (currentTypeId == null || currentTypeId == -1)
          ? null
          : currentTypeId,
      stateId: stateId,
      cityId: cityId,
      priceMin: toDouble(priceMin),
      priceMax: toDouble(priceMax),
      areaMin: toDouble(areaMin),
      areaMax: toDouble(areaMax),
      procedureType: procedureType,
      ownershipType: (procedureType == 'Sale') ? ownershipType : null,
      currency: currency,
      column: sortColumn ?? 'views',
      direction: sortDirection ?? 'desc',
    );
  }

  @override
  List<Object?> get props => [
    stateId,
    cityId,
    procedureType,
    ownershipType,
    currency,
    sortColumn,
    sortDirection,
    priceMin,
    priceMax,
    areaMin,
    areaMax,
  ];
}

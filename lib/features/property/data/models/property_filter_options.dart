class PropertyFilterOptions {
  final int? cityId;
  final int? stateId;
  final int? propertyTypeId;
  final num? areaMin;
  final num? areaMax;
  final String? procedureType;
  final String? ownershipType;
  final num? priceMin;
  final num? priceMax;
  final String? currency;
  final String ?column;
  final String ?direction;

  const PropertyFilterOptions({
    this.cityId,
    this.stateId,
    this.propertyTypeId,
    this.areaMin,
    this.areaMax,
    this.procedureType,
    this.ownershipType,
    this.priceMin,
    this.priceMax,
    this.currency,
    this.column = 'views',
    this.direction = 'desc',
  });

  Map<String, dynamic> toQueryParams({String? cursor}) {
    return {
      if (cityId != null) 'city_id': cityId,
      if (stateId != null) 'state_id': stateId,
      if (propertyTypeId != null) 'property_type_id': propertyTypeId,
      if (areaMin != null) 'area_min': areaMin,
      if (areaMax != null) 'area_max': areaMax,
      if (procedureType != null) 'procedure_type': procedureType,
      if (ownershipType != null) 'ownership_type': ownershipType,
      if (priceMin != null) 'price_min': priceMin,
      if (priceMax != null) 'price_max': priceMax,
      if (currency != null) 'currency': currency,
      'column': column,
      'direction': direction,
      if (cursor != null) 'cursor': cursor,
    };
  }

  PropertyFilterOptions copyWith({
    int? cityId,
    int? stateId,
    int? propertyTypeId,
    double? areaMin,
    double? areaMax,
    String? procedureType,
    String? ownershipType,
    double? priceMin,
    double? priceMax,
    String? currency,
    String? column,
    String? direction,
  }) {
    return PropertyFilterOptions(
      cityId: cityId ?? this.cityId,
      stateId: stateId ?? this.stateId,
      propertyTypeId: propertyTypeId ?? this.propertyTypeId,
      areaMin: areaMin ?? this.areaMin,
      areaMax: areaMax ?? this.areaMax,
      procedureType: procedureType ?? this.procedureType,
      ownershipType: ownershipType ?? this.ownershipType,
      priceMin: priceMin ?? this.priceMin,
      priceMax: priceMax ?? this.priceMax,
      currency: currency ?? this.currency,
      column: column ?? this.column,
      direction: direction ?? this.direction,
    );
  }
}

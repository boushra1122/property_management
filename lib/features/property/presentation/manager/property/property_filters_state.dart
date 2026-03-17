part of 'property_cubit.dart';

class PropertyFilterState {
  final int? currentTypeId;
  final SortMode activeSort;

  const PropertyFilterState({
    this.currentTypeId,
    this.activeSort = SortMode.none,
  });

  PropertyFilterState copyWith({int? currentTypeId, SortMode? activeSort}) {
    return PropertyFilterState(
      currentTypeId: currentTypeId ?? this.currentTypeId,
      activeSort: activeSort ?? this.activeSort,
    );
  }
}

enum SortMode { none, latest, oldest }

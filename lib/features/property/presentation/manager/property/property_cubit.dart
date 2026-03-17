import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/functions/extract_cursor.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';
import 'package:property_management/features/property/data/models/property_filter_options.dart';
import 'package:property_management/features/property/data/repo/property_repo.dart';

part 'property_state.dart';
part 'property_filters_state.dart';

enum PropertyDataState { initial, filtered, byType }

// class PropertyCubit extends Cubit<PropertyState> {
//   PropertyCubit(this.repo) : super(PropertyInitial());
//   PropertyDataState dataState = PropertyDataState.initial;

//   final PropertyRepo repo;
//   String? nextCursor;
//   List<PropertiesModel> _allproperties = [];
//   PropertyFilterOptions? _lastFilter;
//   int? _lastPropertyTypeId;

//   int? currentTypeId;
//   SortMode activeSort = SortMode.none;
//   final scrollController = ScrollController();

//   bool get isLatest => activeSort == SortMode.latest;
//   bool get isOldest => activeSort == SortMode.oldest;

//   void selectPropertyType(int? typeId) {
//     currentTypeId = (typeId == -1) ? null : typeId;
//     _fetch();
//   }

//   void toggleLatest() {
//     activeSort = (activeSort == SortMode.latest)
//         ? SortMode.none
//         : SortMode.latest;
//     _fetch();
//   }

//   void toggleOldest() {
//     activeSort = (activeSort == SortMode.oldest)
//         ? SortMode.none
//         : SortMode.oldest;
//     _fetch();
//   }

//   void refresh() {
//     _fetch();
//   }

//   void _fetch() {
//     if (activeSort == SortMode.none) {
//       if (currentTypeId == null) {
//         getProperties();
//       } else {
//         getPropertiesByType(propertyTypeId: currentTypeId!);
//       }
//     } else {
//       final filter = PropertyFilterOptions(
//         propertyTypeId: currentTypeId,
//         column: 'created_at',
//         direction: activeSort == SortMode.latest ? 'desc' : 'asc',
//       );
//       getPropertiesByFilter(filter);
//     }
//   }

//   void getProperties() async {
//     dataState = PropertyDataState.initial;
//     emit(PropertyLoading());
//     try {
//       final property = await repo.fetchProperty();
//       _allproperties = property.properties;
//       nextCursor = extractCursorString(property.nextPageUrl);
//       emit(PropertySuccess(_allproperties));
//     } catch (e) {
//       emit(PropertyFailure(e.toString()));
//     }
//   }

//   void getMoreProperties() async {
//     if (nextCursor == null) return;
//     emit(PropertyLoadingMore(List.of(_allproperties)));
//     try {
//       PropertiesResponse response;
//       response = await repo.fetchProperty(cursor: nextCursor);
//       _allproperties.addAll(response.properties);
//       nextCursor = extractCursorString(response.nextPageUrl);
//       emit(PropertySuccess(_allproperties));
//     } catch (e) {
//       emit(PropertyFailure(e.toString()));
//     }
//   }

//   void getPropertiesByFilter(PropertyFilterOptions filter) async {
//     dataState = PropertyDataState.filtered;
//     emit(PropertyLoading());
//     try {
//       _lastFilter = filter;
//       final property = await repo.fetchPropertyByFilter(filter: filter);
//       _allproperties = property.properties;
//       nextCursor = extractCursorString(property.nextPageUrl);
//       emit(PropertySuccess(_allproperties));
//     } catch (e) {
//       emit(PropertyFailure(e.toString()));
//     }
//   }

//   void getMoreFilteredProperties() async {
//     if (nextCursor == null || _lastFilter == null) return;
//     emit(PropertyLoadingMore(List.of(_allproperties)));
//     try {
//       final property = await repo.fetchPropertyByFilter(
//         filter: _lastFilter!,
//         cursor: nextCursor,
//       );
//       _allproperties.addAll(property.properties);
//       nextCursor = extractCursorString(property.nextPageUrl);
//       emit(PropertySuccess(_allproperties));
//     } catch (e) {
//       emit(PropertyFailure(e.toString()));
//     }
//   }

//   void getPropertiesByType({required int propertyTypeId}) async {
//     dataState = PropertyDataState.byType;
//     emit(PropertyLoading());
//     try {
//       _lastPropertyTypeId = propertyTypeId;
//       final property = await repo.fetchPropertyByType(
//         propertyTypeId: propertyTypeId,
//       );
//       _allproperties = property.properties;
//       nextCursor = extractCursorString(property.nextPageUrl);
//       emit(PropertySuccess(_allproperties));
//     } catch (e) {
//       emit(PropertyFailure(e.toString()));
//     }
//   }

//   void getMorePropertiesByType() async {
//     if (nextCursor == null || _lastPropertyTypeId == null) return;
//     emit(PropertyLoadingMore(List.of(_allproperties)));
//     try {
//       final property = await repo.fetchPropertyByType(
//         propertyTypeId: _lastPropertyTypeId!,
//         cursor: nextCursor,
//       );
//       _allproperties.addAll(property.properties);
//       nextCursor = extractCursorString(property.nextPageUrl);
//       emit(PropertySuccess(_allproperties));
//     } catch (e) {
//       emit(PropertyFailure(e.toString()));
//     }
//   }

//   void handleScroll(ScrollController controller) {
//     if (controller.position.pixels >=
//         controller.position.maxScrollExtent - 100) {
//       if (state is PropertySuccess && nextCursor != null) {
//         if (dataState == PropertyDataState.filtered) {
//           getMoreFilteredProperties();
//         } else if (dataState == PropertyDataState.initial) {
//           getMoreProperties();
//         } else if (dataState == PropertyDataState.byType) {
//           getMorePropertiesByType();
//         }
//       }
//     }
//   }
// }

class PropertyCubit extends Cubit<PropertyState> {
  PropertyCubit(this.repo) : super(PropertyInitial());

  final PropertyRepo repo;

  PropertyDataState dataState = PropertyDataState.initial;
  String? nextCursor;
  List<PropertiesModel> _allproperties = [];

  PropertyFilterOptions? _lastFilter;
  int? _lastPropertyTypeId;
  final scrollController = ScrollController();

  int? currentTypeId;
  SortMode activeSort = SortMode.none;
  List<PropertiesModel>? _cachedInitial;
  Map<PropertyFilterOptions, List<PropertiesModel>> cachedFiltered = {};
  Map<int, List<PropertiesModel>> cachedByType = {};

  bool get isLatest => activeSort == SortMode.latest;
  bool get isOldest => activeSort == SortMode.oldest;

  void selectPropertyType(int? typeId) {
    currentTypeId = (typeId == -1) ? null : typeId;
    _fetch();
  }

  void toggleLatest() {
    activeSort = (activeSort == SortMode.latest)
        ? SortMode.none
        : SortMode.latest;
    _fetch(forceRefresh: true);
  }

  void toggleOldest() {
    activeSort = (activeSort == SortMode.oldest)
        ? SortMode.none
        : SortMode.oldest;
    _fetch(forceRefresh: true);
  }

  void refresh() {
    _fetch(forceRefresh: true);
  }

  void _fetch({bool forceRefresh = false}) {
    if (activeSort == SortMode.none) {
      if (currentTypeId == null) {
        getProperties(forceRefresh: forceRefresh);
      } else {
        getPropertiesByType(
          propertyTypeId: currentTypeId!,
          forceRefresh: forceRefresh,
        );
      }
    } else {
      final filter = PropertyFilterOptions(
        propertyTypeId: currentTypeId,
        column: 'created_at',
        direction: activeSort == SortMode.latest ? 'desc' : 'asc',
      );
      getPropertiesByFilter(filter, forceRefresh: forceRefresh);
    }
  }

  void getProperties({bool forceRefresh = false}) async {
    dataState = PropertyDataState.initial;
    if (!forceRefresh && _cachedInitial != null) {
      emit(PropertySuccess(_cachedInitial!));
      return;
    }
    emit(PropertyLoading());
    try {
      final property = await repo.fetchProperty();
      _allproperties = property.properties;
      _cachedInitial = _allproperties;
      nextCursor = extractCursorString(property.nextPageUrl);
      emit(PropertySuccess(_allproperties));
    } catch (e) {
      emit(PropertyFailure(e.toString()));
    }
  }

  void getMoreProperties() async {
    if (nextCursor == null) return;
    emit(PropertyLoadingMore(List.of(_allproperties)));
    try {
      final response = await repo.fetchProperty(cursor: nextCursor);
      _allproperties.addAll(response.properties);
      nextCursor = extractCursorString(response.nextPageUrl);
      emit(PropertySuccess(_allproperties));
    } catch (e) {
      emit(PropertyFailure(e.toString()));
    }
  }

  void getPropertiesByFilter(
    PropertyFilterOptions filter, {
    bool forceRefresh = false,
  }) async {
    dataState = PropertyDataState.filtered;
    if (!forceRefresh && cachedFiltered.containsKey(filter)) {
      emit(PropertySuccess(cachedFiltered[filter]!));
      return;
    }
    emit(PropertyLoading());
    try {
      _lastFilter = filter;
      final property = await repo.fetchPropertyByFilter(filter: filter);
      _allproperties = property.properties;
      cachedFiltered[filter] = _allproperties;
      nextCursor = extractCursorString(property.nextPageUrl);
      emit(PropertySuccess(_allproperties));
    } catch (e) {
      emit(PropertyFailure(e.toString()));
    }
  }

  void getMoreFilteredProperties() async {
    if (nextCursor == null || _lastFilter == null) return;
    emit(PropertyLoadingMore(List.of(_allproperties)));
    try {
      final property = await repo.fetchPropertyByFilter(
        filter: _lastFilter!,
        cursor: nextCursor,
      );
      _allproperties.addAll(property.properties);
      nextCursor = extractCursorString(property.nextPageUrl);
      emit(PropertySuccess(_allproperties));
    } catch (e) {
      emit(PropertyFailure(e.toString()));
    }
  }

  void getPropertiesByType({
    required int propertyTypeId,
    bool forceRefresh = false,
  }) async {
    dataState = PropertyDataState.byType;
    if (!forceRefresh && cachedByType.containsKey(propertyTypeId)) {
      emit(PropertySuccess(cachedByType[propertyTypeId]!));
      return;
    }
    emit(PropertyLoading());
    try {
      _lastPropertyTypeId = propertyTypeId;
      final property = await repo.fetchPropertyByType(
        propertyTypeId: propertyTypeId,
      );
      _allproperties = property.properties;
      cachedByType[propertyTypeId] = _allproperties;
      nextCursor = extractCursorString(property.nextPageUrl);
      emit(PropertySuccess(_allproperties));
    } catch (e) {
      emit(PropertyFailure(e.toString()));
    }
  }

  void getMorePropertiesByType() async {
    if (nextCursor == null || _lastPropertyTypeId == null) return;
    emit(PropertyLoadingMore(List.of(_allproperties)));
    try {
      final property = await repo.fetchPropertyByType(
        propertyTypeId: _lastPropertyTypeId!,
        cursor: nextCursor,
      );
      _allproperties.addAll(property.properties);
      nextCursor = extractCursorString(property.nextPageUrl);
      emit(PropertySuccess(_allproperties));
    } catch (e) {
      emit(PropertyFailure(e.toString()));
    }
  }

  void handleScroll(ScrollController controller) {
    if (controller.position.pixels >=
        controller.position.maxScrollExtent - 100) {
      if (state is PropertySuccess && nextCursor != null) {
        if (dataState == PropertyDataState.filtered) {
          getMoreFilteredProperties();
        } else if (dataState == PropertyDataState.initial) {
          getMoreProperties();
        } else if (dataState == PropertyDataState.byType) {
          getMorePropertiesByType();
        }
      }
    }
  }
}

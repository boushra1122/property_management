import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/functions/extract_cursor.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';
import 'package:property_management/features/property/data/models/property_details_model.dart';
import 'package:property_management/features/property/data/repo/property_repo.dart';

part 'property_details_state.dart';

class PropertyDetailsCubit extends Cubit<PropertyDetailsState> {
  final PropertyRepo repo;
  int? _lastPropertyOfficeId;
  List<PropertiesModel> _allproperties = [];
  String? nextCursor;

  PropertyDetailsCubit(this.repo) : super(PropertyDetailsInitial());
  void getPropertyDetails({required int propertyOfficeId}) async {
    emit(PropertyDetailsLoading());
    try {
      final propertyDetails = await repo.fetchPropertyDetails(
        propertyOfficeId: propertyOfficeId,
      );
      emit(PropertyDetailsSuccess(propertyDetails));
    } catch (e) {
      emit(PropertyDetailsFailure(e.toString()));
    }
  }

  void getPropertiesSimilar({required int propertyOfficeId}) async {
    emit(PropertySimilarLoading());
    try {
      _lastPropertyOfficeId = propertyOfficeId;
      final property = await repo.fetchSimilarProperty(
        propertyOfficeId: propertyOfficeId,
      );
      _allproperties = property.properties;
      nextCursor = extractCursorString(property.nextPageUrl);
      emit(PropertySimilarSuccess(_allproperties));
    } catch (e) {
      emit(PropertySimilarFailure(e.toString()));
    }
  }

  void getMorePropertiesSimilar() async {
    if (nextCursor == null || _lastPropertyOfficeId == null) return;
    emit(PropertySimilarLoadingMore(List.of(_allproperties)));
    try {
      final property = await repo.fetchSimilarProperty(
        propertyOfficeId: _lastPropertyOfficeId!,
        cursor: nextCursor,
      );
      _allproperties.addAll(property.properties);
      nextCursor = extractCursorString(property.nextPageUrl);
      emit(PropertySimilarSuccess(_allproperties));
    } catch (e) {
      emit(PropertySimilarFailure(e.toString()));
    }
  }

  void handleScroll(ScrollController controller) {
    if (controller.position.pixels >=
        controller.position.maxScrollExtent - 100) {
      if (state is PropertyDetailsSuccess &&
          state is PropertySimilarSuccess &&
          nextCursor != null) {
        getMorePropertiesSimilar();
      }
    }
  }
}

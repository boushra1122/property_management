import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/functions/extract_cursor.dart';
import 'package:property_management/features/office/data/model/office_details_model.dart';
import 'package:property_management/features/office/data/model/office_rating_request_model.dart';
import 'package:property_management/features/office/data/repo/office_repo.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';

part 'office_details_state.dart';

class OfficeDetailsCubit extends Cubit<OfficeDetailsState> {
  final OfficeRepo repo;

  int? _lastOfficeId;
  OfficeDetailsModel? _cachedOfficeDetails;
  List<PropertiesModel> _allProperties = [];
  Map<int, List<PropertiesModel>> cachedPropertiesByOffice = {};
  String? nextCursor;

  OfficeDetailsCubit(this.repo) : super(OfficeDetailsInitial());

  void getOfficeDetails({required int id, bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedOfficeDetails != null && _lastOfficeId == id) {
      emit(OfficeDetailsSuccess(_cachedOfficeDetails!));
      return;
    }
    emit(OfficeDetailsLoading());
    try {
      final officeDetails = await repo.fetchOfficeDetails(id: id);
      _cachedOfficeDetails = officeDetails;
      _lastOfficeId = id;
      emit(OfficeDetailsSuccess(officeDetails));
    } catch (e) {
      emit(OfficeDetailsFailure(e.toString()));
    }
  }

  void getPropertiesByOffice({
    required int officeId,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && cachedPropertiesByOffice.containsKey(officeId)) {
      _allProperties = cachedPropertiesByOffice[officeId]!;
      emit(PropertyByOfficeSuccess(_allProperties));
      return;
    }
    emit(PropertyByOfficeLoading());
    try {
      _lastOfficeId = officeId;
      final property = await repo.fetchPropertyByOffice(officeId: officeId);
      _allProperties = property.properties;
      cachedPropertiesByOffice[officeId] = _allProperties;
      nextCursor = extractCursorString(property.nextPageUrl);
      emit(PropertyByOfficeSuccess(_allProperties));
    } catch (e) {
      emit(PropertyByOfficeFailure(e.toString()));
    }
  }

  void getMorePropertiesByOffice() async {
    if (nextCursor == null || _lastOfficeId == null) return;
    emit(PropertyByOfficeLoadingMore(List.of(_allProperties)));
    try {
      final property = await repo.fetchPropertyByOffice(
        officeId: _lastOfficeId!,
        cursor: nextCursor,
      );
      _allProperties.addAll(property.properties);
      cachedPropertiesByOffice[_lastOfficeId!] = _allProperties;
      nextCursor = extractCursorString(property.nextPageUrl);
      emit(PropertyByOfficeSuccess(_allProperties));
    } catch (e) {
      emit(PropertyByOfficeFailure(e.toString()));
    }
  }

  void handleScroll(ScrollController controller) {
    if (controller.position.pixels >=
        controller.position.maxScrollExtent - 100) {
      if (state is OfficeDetailsSuccess &&
          state is PropertyByOfficeSuccess &&
          nextCursor != null) {
        getMorePropertiesByOffice();
      }
    }
  }

  Future<void> postRating(OfficeRatingRequestModel model) async {
    emit(RatingLoading());
    try {
      await repo.addRating(model);
      emit(RatingSuccess());
    } catch (e) {
      emit(RatingFailure(e.toString()));
    }
  }

  Future<void> editRating(OfficeRatingRequestModel model) async {
    emit(RatingLoading());
    try {
      await repo.updateRating(model);
      emit(RatingSuccess());
    } catch (e) {
      emit(RatingFailure(e.toString()));
    }
  }

  Future<void> deleteRating(OfficeUnRatingRequestModel model) async {
    emit(UnRatingLoading());
    try {
      await repo.cancelRating(model);
      emit(UnRatingSuccess());
    } catch (e) {
      emit(UnRatingFailure(e.toString()));
    }
  }
}

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/functions/extract_cursor.dart';
import 'package:property_management/features/office/data/model/office_model.dart';
import 'package:property_management/features/office/data/model/office_map_model.dart';
import 'package:property_management/features/office/data/repo/office_repo.dart';
import 'package:property_management/features/office/data/model/office_filter_options.dart';

part 'office_state.dart';

enum OfficeDataState { initial, filtered, searched }

class OfficeCubit extends Cubit<OfficeState> {
  OfficeDataState dataState = OfficeDataState.initial;

  final OfficeRepo repo;
  String? nextCursor;
  int? nextPage;

  List<OfficeModel> _allOffices = [];
  OfficeFilterOptions? _lastFilter;
  List<OfficeMapModel>? _cachedOffices;
  List<OfficeModel>? _cachedAllOffices;
  Map<String, List<OfficeModel>> cachedSearch = {};
  Map<OfficeFilterOptions, List<OfficeModel>> cachedFiltered = {};
  List<OfficeModel>? _cachedFollowed;

  OfficeCubit(this.repo) : super(OfficeInitial());

  void getOffices({bool forceRefresh = false}) async {
    dataState = OfficeDataState.initial;
    if (!forceRefresh && _cachedAllOffices != null) {
      _allOffices = _cachedAllOffices!;
      emit(OfficeSuccess(_allOffices));
      return;
    }
    emit(OfficeLoading());
    try {
      final office = await repo.fetchOffice();
      _allOffices = office.offices;
      _cachedAllOffices = _allOffices;
      nextCursor = extractCursorString(office.nextPageUrl);
      emit(OfficeSuccess(_allOffices));
    } catch (e) {
      emit(OfficeFailure(e.toString()));
    }
  }

  void getMoreOffices() async {
    if (nextCursor == null) return;
    emit(OfficeLoadingMore(List.of(_allOffices)));
    try {
      final response = await repo.fetchOffice(cursor: nextCursor);
      _allOffices.addAll(response.offices);
      _cachedAllOffices = _allOffices;
      nextCursor = extractCursorString(response.nextPageUrl);
      emit(OfficeSuccess(_allOffices));
    } catch (e) {
      emit(OfficeFailure(e.toString()));
    }
  }

  void getOfficesBySearch({required String query}) async {
    emit(OfficeLoading());
    try {
      final officesList = await repo.fetchOfficeSearch(query: query);
      _allOffices = officesList;
      cachedSearch[query] = _allOffices;
      nextCursor = null;
      emit(OfficeSuccess(_allOffices));
    } catch (e) {
      emit(OfficeFailure(e.toString()));
    }
  }

  void getOfficesByFilter(
    OfficeFilterOptions filter, {
    bool forceRefresh = false,
  }) async {
    dataState = OfficeDataState.filtered;
    if (!forceRefresh && cachedFiltered.containsKey(filter)) {
      _allOffices = cachedFiltered[filter]!;
      emit(OfficeSuccess(_allOffices));
      return;
    }
    emit(OfficeLoading());
    try {
      _lastFilter = filter;
      final office = await repo.fetchOfficesByFilter(filter: filter);
      _allOffices = office.offices;
      cachedFiltered[filter] = _allOffices;
      nextPage = extractCursorInt(office.nextPageUrl);
      emit(OfficeSuccess(_allOffices));
    } catch (e) {
      emit(OfficeFailure(e.toString()));
    }
  }

  void getMoreFilteredOffices() async {
    if (nextCursor == null || _lastFilter == null) return;

    emit(OfficeLoadingMore(List.of(_allOffices)));

    try {
      final office = await repo.fetchOfficesByFilter(
        filter: _lastFilter!,
        page: nextPage,
      );
      _allOffices.addAll(office.offices);
      cachedFiltered[_lastFilter!] = _allOffices;
      nextCursor = extractCursorString(office.nextPageUrl);
      emit(OfficeSuccess(_allOffices));
    } catch (e) {
      emit(OfficeFailure(e.toString()));
    }
  }

  void getMoreFollowedOffices({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedFollowed != null) {
      emit(OfficeSuccess(_cachedFollowed!));
      return;
    }

    emit(OfficeLoading());
    try {
      final office = await repo.fetchMoreFollowedOffices();
      _cachedFollowed = office.offices;
      emit(OfficeSuccess(office.offices));
    } catch (e) {
      emit(OfficeFailure(e.toString()));
    }
  }

  void getOfficesMap({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedOffices != null) {
      emit(OfficeMapSuccess(_cachedOffices!));
      return;
    }

    emit(OfficeMapLoading());
    try {
      final office = await repo.fetchOfficesMap();
      _cachedOffices = office.offices;
      emit(OfficeMapSuccess(office.offices));
    } catch (e) {
      emit(OfficeMapFailure(e.toString()));
    }
  }

  void handleScroll(ScrollController controller) {
    if (controller.position.pixels >=
        controller.position.maxScrollExtent - 100) {
      if (state is OfficeSuccess && nextCursor != null) {
        if (dataState == OfficeDataState.filtered) {
          getMoreFilteredOffices();
        } else if (dataState == OfficeDataState.initial) {
          getMoreOffices();
        }
      }
    }
  }
}

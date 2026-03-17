import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/functions/extract_cursor.dart';
import 'package:property_management/features/location/data/models/city_model.dart';
import 'package:property_management/features/location/data/repo/location_repo.dart';

part 'city_state.dart';

class CityCubit extends Cubit<CityState> {
  final LocationRepo repo;

  List<CityModel> _allCities = [];
  int? nextPage;
  int? _currentStateId;

  List<CityModel>? _cachedInitialCities;
  Map<int, List<CityModel>> cachedCitiesByState = {};

  CityCubit(this.repo) : super(CityInitial());

  Future<void> getInitialCities() async {
    if (_cachedInitialCities != null) {
      emit(CitySuccess(_cachedInitialCities!));
      return;
    }
    emit(CityLoading());
    try {
      final response = await repo.fetchCitiesWithCursor();
      _allCities = response.cities;
      nextPage = extractCursorInt(response.nextPageUrl);
      _currentStateId = null;
      _cachedInitialCities = _allCities;
      emit(CitySuccess(_allCities));
    } catch (e) {
      emit(CityFailure(e.toString()));
    }
  }

  Future<void> getCitiesByState({required int id}) async {
    if (cachedCitiesByState.containsKey(id)) {
      emit(CitySuccess(cachedCitiesByState[id]!));
      return;
    }
    emit(CityLoading());
    try {
      final response = await repo.fetchCitiesByStateWithCursor(stateId: id);
      _allCities = response.cities;
      nextPage = extractCursorInt(response.nextPageUrl);
      _currentStateId = id;
      cachedCitiesByState[id] = _allCities;
      emit(CitySuccess(_allCities));
    } catch (e) {
      emit(CityFailure(e.toString()));
    }
  }

  Future<void> getMoreCities() async {
    if (nextPage == null) return;
    emit(CityLoadingMore(_allCities));
    try {
      CitiesResponse response;
      if (_currentStateId != null) {
        response = await repo.fetchCitiesByStateWithCursor(
          stateId: _currentStateId!,
          page: nextPage,
        );
      } else {
        response = await repo.fetchCitiesWithCursor(page: nextPage);
      }
      _allCities.addAll(response.cities);
      nextPage = extractCursorInt(response.nextPageUrl);
      if (_currentStateId == null) {
        _cachedInitialCities = _allCities;
      } else {
        cachedCitiesByState[_currentStateId!] = _allCities;
      }
      emit(CitySuccess(_allCities));
    } catch (e) {
      emit(CityFailure(e.toString()));
    }
  }
}

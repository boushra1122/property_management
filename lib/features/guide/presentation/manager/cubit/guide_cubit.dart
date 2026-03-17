// features/guide/presentation/manager/cubit/guide_cubit.dart
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';
import 'package:property_management/features/guide/data/model/citydetailsmodel.dart';
import 'package:property_management/features/guide/data/model/citymodel.dart';
part 'guide_state.dart';

class GuideCubit extends Cubit<GuideState> {
  final ApiConsumer api;
  int currentPage = 1;
  int? nextPage;
  int? previousPage;
  List<Cities> cities = [];
  City? cityDetail;

  GuideCubit(this.api) : super(GuideInitial());

  int? extractPageNumber(String? url) {
    if (url == null) return null;
    final uri = Uri.tryParse(url);
    if (uri == null) return null;
    final pageStr = uri.queryParameters['page'];
    if (pageStr == null) return null;
    return int.tryParse(pageStr);
  }

  Future<void> fetchNextPage() async {
    if (nextPage != null) {
      await _fetchCities(page: nextPage);
    }
  }

  Future<void> fetchCities({int? page}) async {
    await _fetchCities(page: page);
  }

  Future<void> searchCities({required String query, int? page}) async {
    await _fetchCities(query: query, page: page);
  }

  Future<void> _fetchCities({String? query, int? page}) async {
    emit(GuideLoading());
    try {
      final queryParams = <String, String>{};
      if (query != null) queryParams['q'] = query;
      if (page != null) queryParams['page'] = page.toString();

      final endpoint = query != null
          ? EndPoints.searchcitybyname
          : EndPoints.guideCity;
      final response = await api.get(
        endpoint,
        queryParameters: queryParams,
        requiresToken: false,
        requiresLocale: true,
      );

      final cityModel = CityModel.fromJson(response);

      if (cityModel.success == true && cityModel.data != null) {
        if (page == null || page == 1) {
          cities = cityModel.data!.cities ?? [];
          currentPage = 1;
        } else {
          cities.addAll(cityModel.data!.cities ?? []);
          currentPage = page;
        }

        nextPage = extractPageNumber(cityModel.data!.nextPageUrl);
        previousPage = extractPageNumber(cityModel.data!.previousPageUrl);

        final detailsFutures = cities.map(
          (city) => fetchCityDescription(city.id),
        );
        final details = await Future.wait(detailsFutures);
        for (var i = 0; i < cities.length; i++) {
          cities[i].description = details[i]?.description;
        }

        emit(GuideSuccess(cities: cities));
      } else {
        emit(GuideFailure(errMessage: cityModel.message ?? "Unknown error"));
      }
    } on ServerException catch (e) {
      emit(GuideFailure(errMessage: e.errModel.errorMessage));
    }
  }

  Future<City?> fetchCityDescription(int? cityId) async {
    if (cityId == null) return null;
    try {
      final response = await api.get(
        '${EndPoints.guidecitydetails}$cityId',
        requiresToken: false,
        requiresLocale: true,
      );
      final cityDetailModel = CityDetailModel.fromJson(response);
      if (cityDetailModel.success == true && cityDetailModel.data != null) {
        return cityDetailModel.data!.city;
      } else {
        return null;
      }
    } on ServerException catch (_) {
      return null;
    }
  }

  Future<void> fetchCitiesByState({required int stateId, int? page}) async {
    emit(GuideLoading());
    try {
      final queryParams = <String, String>{'state_id': stateId.toString()};
      if (page != null) {
        queryParams[ApiKey.page] = page.toString();
      }

      final response = await api.get(
        EndPoints.citybystate,
        queryParameters: queryParams,
        requiresToken: false,
        requiresLocale: true,
      );

      final cityModel = CityModel.fromJson(response);

      if (cityModel.success == true && cityModel.data != null) {
        if (page == null || page == 1) {
          cities = cityModel.data!.cities ?? [];
          currentPage = 1;
        } else {
          cities.addAll(cityModel.data!.cities ?? []);
          currentPage = page;
        }

        nextPage = extractPageNumber(cityModel.data!.nextPageUrl);
        previousPage = extractPageNumber(cityModel.data!.previousPageUrl);

        final detailsFutures = cities.map(
          (city) => fetchCityDescription(city.id),
        );
        final details = await Future.wait(detailsFutures);
        for (var i = 0; i < cities.length; i++) {
          cities[i].description = details[i]?.description;
        }

        emit(GuideSuccess(cities: cities));
      } else {
        emit(GuideFailure(errMessage: cityModel.message ?? "Unknown error"));
      }
    } on ServerException catch (e) {
      emit(GuideFailure(errMessage: e.errModel.errorMessage));
    }
  }
}

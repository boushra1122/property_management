// features/favourite/data/repo/favorite_repo.dart
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:property_management/core/utils/end_point.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';
import 'package:property_management/features/favourite/data/models/favorite_request_model.dart';
import 'package:property_management/features/favourite/data/models/fetchfavouriteproperty.dart';

class FavoriteRepo {
  final ApiConsumer api;

  FavoriteRepo({required this.api});

  Future<void> addFavorite(FavoriteRequestModel model) async {
    try {
      final formData = await model.toFormData();
      final response = await api.post(
        EndPoint.favoriteAdd,
        data: formData,
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed add property to favorite');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed add property to favorite';
      }
    }
  }

  Future<void> cancelAddToFavorite(FavoriteRequestModel model) async {
    try {
      final response = await api.delete(
        EndPoint.favoriteDelete,
        data: {"property_office_id": model.propertyOfficeId},
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed to cancel add to favorite');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to cancel add to favorite';
      }
    }
  }

  Future<Either<String, FetchFavouriteProperty>> getFavoriteProperties() async {
    try {
      final response = await api.get(
        EndPoints.favouritlist,
        requiresToken: true,
        requiresLocale: true,
      );
      final favoriteModel = FetchFavouriteProperty.fromJson(response);
      if (favoriteModel.success == true &&
          favoriteModel.data?.propertyOffices != null) {
        return Right(favoriteModel);
      } else {
        return Left(favoriteModel.message ?? "Unknown error");
      }
    } on ServerException catch (e) {
      return Left(e.errModel.errorMessage);
    } catch (e) {
      return Left(e.toString());
    }
  }
}

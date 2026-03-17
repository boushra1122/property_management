import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:property_management/core/utils/end_point.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';
import 'package:property_management/features/Authorizedoffice/data/models/fetchfollowoffice.dart';
import 'package:property_management/features/Authorizedoffice/data/models/follow_request_model.dart';

class FollowRepo {
  final ApiConsumer api;

  FollowRepo({required this.api});

  Future<void> addFollow(FollowRequestModel model) async {
    try {
      final formData = await model.toFormData();
      final response = await api.post(
        EndPoint.followAdd,
        data: formData,
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed follow office');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed follow office';
      }
    }
  }

  Future<void> unFollow(FollowRequestModel model) async {
    try {
      final response = await api.delete(
        EndPoint.followDelete,
        data:{"office_id": model.officeId},
        headers: {'Accept': 'application/json'},
        requiresLocale: true,
        requiresToken: true,
      );
      if (response['success'] != true) {
        throw Exception('Failed to cancel follow');
      }
    } catch (e) {
      if (e is DioException) {
        throw e.response?.data['error_message'] ?? 'Unexpected error';
      } else {
        throw 'Failed to cancel follow';
      }
    }
  }




 Future<Either<String, FetchFollowOffice>> getFollowedOffices() async {
  try {
    final response = await api.get(
      EndPoints.followlist,
      requiresToken: true,
      requiresLocale: true,
    );

    final followModel = FetchFollowOffice.fromJson(response);

    if (followModel.success == true && followModel.data?.offices != null) {
      return Right(followModel);
    } else {
      return Left(followModel.message ?? "Unknown error");
    }
  } on ServerException catch (e) {
    return Left(e.errModel.errorMessage);
  } catch (e) {
    return Left(e.toString());
  }
}









}
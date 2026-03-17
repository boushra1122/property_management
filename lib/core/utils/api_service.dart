// import 'dart:developer';

// import 'package:dio/dio.dart';

// class ApiService {
//   final Dio _dio;

//   ApiService(this._dio);

//   Future<Map<String, dynamic>> get({
//     required String endPoint,
//     Map<String, dynamic>? headers,
//     Map<String, dynamic>? queryParameters,
//   }) async {
//     try {
//       var response = await _dio.get(
//         endPoint,
//         options: Options(headers: headers),
//         queryParameters: queryParameters,
//       );
//       print(response.statusCode);
//       print(response.data);
//       return response.data;
//     } catch (e) {
//       log("ERROR: $e");
//       rethrow;
//     }
//   }

//   Future<Map<String, dynamic>> post({
//     required String endPoint,
//     dynamic data,
//     Map<String, dynamic>? headers,
//   }) async {
//     try {
//       var response = await _dio.post(
//         endPoint,
//         data: data,
//         options: Options(headers: headers,),
//       );
//       print(response.statusCode);
//       print(response.data);
//       return response.data;
//     } catch (e) {
//       log("ERROR: $e");
//       rethrow;
//     }
//   }

//   Future<Map<String, dynamic>> delete({
//     required String endPoint,
//     Map<String, dynamic>? headers,
//   }) async {
//     try {
//       var response = await _dio.delete(
//         endPoint,
//         options: Options(headers: headers),
//       );
//       print(response.statusCode);
//       print(response.data);
//       return response.data;
//     } catch (e) {
//       log("ERROR: $e");
//       rethrow;
//     }
//   }
// }

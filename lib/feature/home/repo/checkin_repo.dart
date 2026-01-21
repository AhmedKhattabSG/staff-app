import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:staff_attendance/core/Api/base_repo.dart';
import 'package:staff_attendance/core/Api/end_points.dart';

class CheckInRepo extends BaseRepository {
  Future<CheckInResult?> checkIn({
    required double latitude,
    required double longtude,
    required String placeName,
  }) async {
    try {
      final dioInstance = await dio.getDio();

      final response = await dioInstance.post(
        EndPoints.checkIn,
        data: {
          "Latitude": latitude,
          "Longitude": longtude,
          "PlaceName": placeName,
        },
      );

      // ✅ 200
      return CheckInResult(statusCode: response.statusCode ?? 200);
    } on DioException catch (e) {
      // ❌ 400 أو غيره
      return CheckInResult(
        statusCode: e.response?.statusCode ?? 500,
        message: e.response?.data['message'],
      );
    } catch (e) {
      if (kDebugMode) {
        print("CHECK-IN ERROR: $e");
      }
      return null;
    }
  }




   Future<CheckInResult?> checkOut({
    required double latitude,
    required double longtude,
    required String placeName,
  }) async {
    try {
      final dioInstance = await dio.getDio();

      final response = await dioInstance.post(
        EndPoints.checkOut,
        data: {
          "Latitude": latitude,
          "Longitude": longtude,
          "PlaceName": placeName,
        },
      );

      // ✅ 200
      return CheckInResult(statusCode: response.statusCode ?? 200);
    } on DioException catch (e) {
      // ❌ 400 أو غيره
      return CheckInResult(
        statusCode: e.response?.statusCode ?? 500,
        message: e.response?.data['message'],
      );
    } catch (e) {
      if (kDebugMode) {
        print("CHECK-OUT ERROR: $e");
      }
      return null;
    }
  }
}










class CheckInResult {
  final int statusCode;
  final String? message;

  CheckInResult({required this.statusCode, this.message});
}

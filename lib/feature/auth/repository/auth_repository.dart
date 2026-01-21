import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:staff_attendance/core/Api/base_repo.dart';
import 'package:staff_attendance/core/Api/end_points.dart';

import 'package:flutter/foundation.dart';

class AuthRepository extends BaseRepository {
  AuthRepository();
  var state = '';
  Future<Either<String, Map<String, dynamic>>> login({
    required String nationalID,
    required String password,
  }) async {
    var d = await dio.getDio();
    try {
      final response = await d.post(
        EndPoints.login,
        data: {"NationalId": nationalID, "Pin": password},
      );

      if (response.statusCode == 200) {
        return Right({
          "fullName": response.data["name"],
          "isAdmin": response.data["isAdmin"],

          "token": response.data["token"],
          "employeeId": response.data["employeeId"],
        });
      } else if (response.statusCode == 400) {
        if (kDebugMode) {
          print(response.data);
        }

        return Left("Email not found !".tr());
      } else {
        return Left("Login failed !".tr());
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.badResponse) {
        return Left("The email or password is not correct".tr());
      }

      return Left("${error.response}");
    }
  }

  Future<Either<String, Map<String, dynamic>>> signUp({
    required String nationalID,
    required String password,
    required String fullName,
    required String phoneNumber,
  }) async {
    var d = await dio.getDio();
    try {
      final response = await d.post(
        EndPoints.signUp,
        data: {
          "NationalId": nationalID,
          "Pin": password,
          "FullName": fullName,
          "PhoneNumber": phoneNumber,
          "IsActive": true,
        },
      );

      if (response.statusCode == 200) {
        return Right({"success": true});
      } else if (response.statusCode == 400) {
        if (kDebugMode) {
          print(response.data);
        }

        return Left("Email not found !".tr());
      } else {
        return Left("Login failed !".tr());
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.badResponse) {
        return Left("The email or password is not correct".tr());
      }

      return Left("${error.response}");
    }
  }
}

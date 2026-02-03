import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:staff_attendance/core/Api/base_repo.dart';
import 'package:staff_attendance/core/Api/end_points.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/model/report_details.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/model/staff_Report.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/model/staff_attendance.dart';

class StaffAttendanceRepo extends BaseRepository {
  Future<List<StaffAttendanceModel>> getStaffAttendanceData() async {
    List<StaffAttendanceModel> staff = [];
    var dioInstance = await dio.getDio();

    try {
      var response = await dioInstance.get(EndPoints.staffAttendance);

      if (response.statusCode == 200) {
        final List<dynamic> staffResponseJson = response.data;

        staff = staffResponseJson
            .map((item) => StaffAttendanceModel.fromJson(item))
            .toList();

        if (kDebugMode) {
          print("Fetched from API: $staff");
        }
      } else {
        if (kDebugMode) {
          print('Error in get data: ${response.statusCode}');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Exception: $e');
        print("Loaded from cache: $staff");
      }
    }

    return staff;
  }

  Future<Report?> getStaffData({
    required String fromDate,
    required String toDate,
   
  }) async {
    Report? staffData;
    var dioInstance = await dio.getDio();

    try {
      final response = await dioInstance.post(
        EndPoints.report,
        data: {"fromDate": fromDate, "toDate": toDate},
      );

      if (response.statusCode == 200) {
        // تأكد لو response.data String أو Map
        final Map<String, dynamic> json = response.data is String
            ? jsonDecode(response.data)
            : response.data;

        // حوله للموديل
        staffData = Report.fromJson(json);

        if (kDebugMode) {
          print("Fetched from API: $staffData");
        }
      } else {
        if (kDebugMode) {
          print('Error in get data: ${response.statusCode}');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Exception: $e');
        print("Loaded from cache: $staffData");
      }
    }

    return staffData;
  }

















    Future<ReportDetails?> getStaffDetails({
    required String fromDate,
    required String toDate,
    required int id,
  }) async {
    ReportDetails? staffData;
    var dioInstance = await dio.getDio();

    try {
      final response = await dioInstance.post(
        EndPoints.reportDetails,
        data: {"fromDate": fromDate, "toDate": toDate, "employeeId": id},
      );

      if (response.statusCode == 200) {
        // تأكد لو response.data String أو Map
        final Map<String, dynamic> json = response.data is String
            ? jsonDecode(response.data)
            : response.data;

        // حوله للموديل
        staffData = ReportDetails.fromJson(json);

        if (kDebugMode) {
          print("Fetched from API: $staffData");
        }
      } else {
        if (kDebugMode) {
          print('Error in get data: ${response.statusCode}');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Exception: $e');
        print("Loaded from cache: $staffData");
      }
    }

    return staffData;
  }
}

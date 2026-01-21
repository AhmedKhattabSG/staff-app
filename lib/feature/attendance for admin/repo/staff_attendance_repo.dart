
import 'package:flutter/foundation.dart';
import 'package:staff_attendance/core/Api/base_repo.dart';
import 'package:staff_attendance/core/Api/end_points.dart';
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
}

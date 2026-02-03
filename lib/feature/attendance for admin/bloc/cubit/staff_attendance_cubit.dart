import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/model/report_details.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/model/staff_Report.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/model/staff_attendance.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/repo/staff_attendance_repo.dart';

part 'staff_attendance_state.dart';

class StaffAttendanceCubit extends Cubit<StaffAttendanceState> {
  StaffAttendanceRepo? staffAttendanceRepo;
  StaffAttendanceCubit(this.staffAttendanceRepo)
    : super(StaffAttendanceInitial());

  List<StaffAttendanceModel>? staffAttendanceList;
  Future<void> getStaffAttendance() async {
    emit(StaffAttendanceLoading());

    try {
      final result = await staffAttendanceRepo!.getStaffAttendanceData();

      if (result.isEmpty) {
        staffAttendanceList = [];
        emit(StaffAttendanceEmpty());
      } else {
        staffAttendanceList = result;
        emit(StaffAttendanceSuccess());
      }
    } catch (e) {
      if (kDebugMode) {
        print("Staff Attendance Cubit Error: $e");
      }
      emit(StaffAttendanceError());
    }
  }

  Report? staffReport; // بدل staffList

  Future<void> getStaffData({
    required String fromDate,
    required String toDate,
  }) async {
    emit(StaffAttendanceLoading());

    try {
      final result = await staffAttendanceRepo!.getStaffData(
        fromDate: fromDate,
        toDate: toDate,
      );

      if (result == null || result.data == null || result.data!.isEmpty) {
        staffReport = null;
        emit(StaffAttendanceEmpty());
      } else {
        staffReport = result;
        emit(StaffAttendanceSuccess());
      }
    } catch (e) {
      if (kDebugMode) {
        print("Staff Attendance Cubit Error: $e");
      }
      emit(StaffAttendanceError());
    }
  }

  ReportDetails? staffReportDetails; // بدل staffList

  Future<void> getStaffDetails({
    required String fromDate,
    required String toDate,
    required int id,
  }) async {
    emit(StaffAttendanceLoading());

    try {
      final result = await staffAttendanceRepo!.getStaffDetails(
        fromDate: fromDate,
        toDate: toDate,
        id: id,
      );

      if (result == null || result.data == null || result.data!.isEmpty) {
        staffReport = null;
        emit(StaffAttendanceEmpty());
      } else {
        staffReportDetails = result;
        emit(StaffAttendanceSuccess());
      }
    } catch (e) {
      if (kDebugMode) {
        print("Staff Attendance Cubit Error: $e");
      }
      emit(StaffAttendanceError());
    }
  }

  String? selectedDateFrom;
  void selectDateFrom(String dateFrom) {
    selectedDateFrom = dateFrom;
  }

  String? selectedDateTo;
  void selectDateTo(String dateTo) {
    selectedDateTo = dateTo;
  }
}

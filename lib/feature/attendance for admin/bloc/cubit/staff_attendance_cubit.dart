import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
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

      // 🟡 مفيش بيانات
      if (result.isEmpty) {
        staffAttendanceList = [];
        emit(StaffAttendanceEmpty());
      }
      // 🟢 بيانات موجودة
      else {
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
}

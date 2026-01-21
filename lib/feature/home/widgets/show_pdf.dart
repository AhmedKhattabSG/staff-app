import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff_attendance/core/theming/colors.dart';
import 'package:staff_attendance/core/widgets/custom_texts.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/bloc/cubit/staff_attendance_cubit.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/repo/pdf.dart';

class ShowPdf extends StatelessWidget {
  const ShowPdf({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () async {
        await context.read<StaffAttendanceCubit>().getStaffAttendance();
       await StaffAttendancePdfService.generateAndShareAttendance(
          data: context.read<StaffAttendanceCubit>().staffAttendanceList!,
        );
      },
      child: Container(
        height: 90,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.blue,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.picture_as_pdf, color: Colors.white, size: 32),
            const SizedBox(width: 12),
            Text16(
              text: "عرض تقرير الحضور",
              textColor: Colors.white,
              weight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}

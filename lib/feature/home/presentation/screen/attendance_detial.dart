import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:staff_attendance/core/theming/colors.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/bloc/cubit/staff_attendance_cubit.dart';

import 'package:staff_attendance/feature/attendance%20for%20admin/model/report_details.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/repo/pdf.dart';

// class AttendanceDetial extends StatelessWidget {
//   const AttendanceDetial({super.key, required this.employeeName});

//   final String employeeName;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         toolbarHeight: 70.h,

//         iconTheme: IconThemeData(color: AppColors.grey),
//         title: Text18(text: "تفاصيل الحضور", textColor: AppColors.bigTextColor),
//         backgroundColor: AppColors.primaryColor,
//         centerTitle: true,
//       ),
//       body: BlocBuilder<StaffAttendanceCubit, StaffAttendanceState>(
//         builder: (context, state) {
//           if (state is StaffAttendanceLoading) {
//             return Center(child: CircularProgressIndicator());
//           }
//           if (state is StaffAttendanceError) {
//             return Center(
//               child: Text16(text: "حدث خطأ", textColor: AppColors.black),
//             );
//           }
//           if (state is StaffAttendanceEmpty) {
//             return Center(
//               child: Text16(
//                 text: "لا يوجد  بيانات لعرضها",
//                 textColor: AppColors.black,
//               ),
//             );
//           } else {
//             List<DataDetails> data = context
//                 .read<StaffAttendanceCubit>()
//                 .staffReportDetails!
//                 .data!;
//             return SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: DataTable(
//                 headingRowColor: WidgetStateProperty.all(Colors.grey.shade200),
//                 headingTextStyle: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                   color: Colors.black,
//                 ),
//                 columns: const [
//                   DataColumn(label: Text('الاسم')),
//                   DataColumn(label: Text('تاريخ')),
//                   DataColumn(label: Text('وقت الدخول')),
//                   DataColumn(label: Text('وقت الخروج')),
//                 ],
//                 rows: data.asMap().entries.map((entry) {
//                   int index = entry.key;
//                   DataDetails day = entry.value;

//                   return DataRow(
//                     cells: [
//                       DataCell(Text(employeeName)),
//                       DataCell(Text(day.date ?? '-')),
//                       DataCell(Text(day.checkInTime ?? '-')),
//                       DataCell(Text(day.checkOutTime ?? '-')),
//                     ],
//                   );
//                 }).toList(),
//               ),
//             );
//           }
//         },
//       ),
//     );
//   }
// }

class AttendanceDetial extends StatelessWidget {
  const AttendanceDetial({super.key, required this.employeeName});

  final String employeeName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text("تفاصيل الحضور", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            tooltip: "تحويل PDF",
            onPressed: () async {
              final staffReportDetails = context
                  .read<StaffAttendanceCubit>()
                  .staffReportDetails;
              if (staffReportDetails?.data != null &&
                  staffReportDetails!.data!.isNotEmpty) {
                final data = context
                    .read<StaffAttendanceCubit>()
                    .staffReportDetails!
                    .data!;
                StaffAttendancePdfService.generateAndOpenPdf(
                  employeeName: employeeName,
                  data: data,
                );
              }
            },
          ),
        ],
      ),
      body: BlocBuilder<StaffAttendanceCubit, StaffAttendanceState>(
        builder: (context, state) {
          if (state is StaffAttendanceLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is StaffAttendanceError) {
            return const Center(child: Text("حدث خطأ"));
          }
          if (state is StaffAttendanceEmpty) {
            return const Center(child: Text("لا يوجد بيانات لعرضها"));
          } else {
            List<DataDetails> data = context
                .read<StaffAttendanceCubit>()
                .staffReportDetails!
                .data!;
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: MaterialStateProperty.all(
                  Colors.grey.shade200,
                ),
                headingTextStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black,
                ),
                columns: const [
                  DataColumn(label: Text('الاسم')),
                  DataColumn(label: Text('تاريخ')),
                  DataColumn(label: Text('وقت الدخول')),
                  DataColumn(label: Text('وقت الخروج')),
                ],
                rows: data.asMap().entries.map((entry) {
                  
                  DataDetails day = entry.value;

                  return DataRow(
                    cells: [
                      DataCell(Text(employeeName)),
                      DataCell(Text(day.date ?? '-')),
                      DataCell(Text(day.checkInTime ?? '-')),
                      DataCell(Text(day.checkOutTime ?? '-')),
                    ],
                  );
                }).toList(),
              ),
            );
          }
        },
      ),
    );
  }
}

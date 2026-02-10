import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/bloc/cubit/staff_attendance_cubit.dart';

class SimpleDateRange extends StatefulWidget {
  const SimpleDateRange({super.key});

  @override
  State<SimpleDateRange> createState() => _SimpleDateRangeState();
}

class _SimpleDateRangeState extends State<SimpleDateRange> {
  static DateTime? fromDate;
  static DateTime? toDate;

  Future<void> pickFromDate() async {
     setState(() => toDate =null);
    final date = await showDatePicker(
      context: context,
      initialDate: fromDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (date != null) {
      setState(() => fromDate = date);
    }
    context.read<StaffAttendanceCubit>().selectDateFrom(
      formatter.format(fromDate!),
    );
    print(context.read<StaffAttendanceCubit>().selectedDateFrom);
  }

  final formatter = DateFormat('yyyy-MM-dd');

  Future<void> pickToDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: toDate ?? fromDate ?? DateTime.now(),
      firstDate: fromDate ?? DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date != null) {
      setState(() => toDate = date);
    }
    context.read<StaffAttendanceCubit>().selectDateTo(
      formatter.format(toDate!),
    );
    context.read<StaffAttendanceCubit>().getStaffData(
      fromDate: formatter.format(fromDate!),
      toDate: formatter.format(toDate!),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: pickFromDate,
          child: Text(
            fromDate == null
                ? 'من تاريخ'
                : 'من: ${fromDate!.day}/${fromDate!.month}/${fromDate!.year}',
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton(
          onPressed: pickToDate,
          child: Text(
            toDate == null
                ? 'إلى تاريخ'
                : 'إلى: ${toDate!.day}/${toDate!.month}/${toDate!.year}',
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:staff_attendance/core/helper/extensions.dart';
import 'package:staff_attendance/core/routing/args.dart';
import 'package:staff_attendance/core/routing/routes.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/model/staff_Report.dart';

class EmployeesTable extends StatelessWidget {
  final List<Data> employees;
  final String toDate;
  final String fromDate;

  const EmployeesTable({
    super.key,
    required this.employees,
    required this.toDate,
    required this.fromDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStateProperty.all(Colors.grey.shade200),
          dataRowColor: WidgetStateProperty.resolveWith<Color?>((
            Set<WidgetState> states,
          ) {
            if (states.contains(WidgetState.selected)) {
              return Colors.blue.shade100;
            }
            return null; // default
          }),
          headingTextStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 16,
          ),
          columnSpacing: 30,
          columns: const [
            DataColumn(label: Text('#')), // رقم الصف
            DataColumn(label: Text('الاسم')),

            DataColumn(label: Text('التفاصيل')),
          ],
          rows: employees.asMap().entries.map((entry) {
            int index = entry.key;

            Data employee = entry.value;

            return DataRow(
              cells: [
                DataCell(Text('${index + 1}')), // رقم الصف
                DataCell(Text(employee.fullName ?? '-')),

                DataCell(
                  IconButton(
                    icon: const Icon(Icons.visibility, color: Colors.blue),
                    tooltip: 'عرض التفاصيل',
                    onPressed: () {
                      context.pushNamed(
                        Routes.attendanceDetial,
                        arguments: AttendanceDetailsArgs(
                          fromDate: fromDate,
                          toDate: toDate,
                          id: employee.employeeId!,
                          name: employee.fullName!,
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}

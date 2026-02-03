class AttendanceDetailsArgs {
  AttendanceDetailsArgs({
    required this.fromDate,
    required this.toDate,
    required this.id, required this.name,
  });

  final String fromDate;
  final String toDate;
   final String name;
  final int id;
}

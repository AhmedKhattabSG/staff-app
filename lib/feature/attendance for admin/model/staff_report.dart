class Report {
  String? fromDate;
  String? toDate;
  List<Data>? data;

  Report({
    this.fromDate,
    this.toDate,
    this.data,
  });

  factory Report.fromJson(Map<String, dynamic> json) {
    return Report(
      fromDate: json['fromDate'] as String?,
      toDate: json['toDate'] as String?,
      data: json['data'] != null
          ? List<Data>.from(
              (json['data'] as List).map(
                (e) => Data.fromJson(e),
              ),
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fromDate': fromDate,
      'toDate': toDate,
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class Data {
  int? employeeId;
  String? fullName;
  String? nationalId;
  int? attendanceDays;

  Data({
    this.employeeId,
    this.fullName,
    this.nationalId,
    this.attendanceDays,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      employeeId: json['employeeId'] as int?,
      fullName: json['fullName'] as String?,
      nationalId: json['nationalId'] as String?,
      attendanceDays: json['attendanceDays'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'employeeId': employeeId,
      'fullName': fullName,
      'nationalId': nationalId,
      'attendanceDays': attendanceDays,
    };
  }
}

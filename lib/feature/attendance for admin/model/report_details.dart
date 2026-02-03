class ReportDetails {
  int? employeeId;
  String? fullName;
  String? nationalId;
  String? fromDate;
  String? toDate;
  int? totalDays;
  List<DataDetails>? data;

  ReportDetails({
    this.employeeId,
    this.fullName,
    this.nationalId,
    this.fromDate,
    this.toDate,
    this.totalDays,
    this.data,
  });

  factory ReportDetails.fromJson(Map<String, dynamic> json) {
    return ReportDetails(
      employeeId: json['employeeId'],
      fullName: json['fullName'],
      nationalId: json['nationalId'],
      fromDate: json['fromDate'],
      toDate: json['toDate'],
      totalDays: json['totalDays'],
      data: json['data'] != null
          ? (json['data'] as List).map((e) => DataDetails.fromJson(e)).toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['employeeId'] = employeeId;
    json['fullName'] = fullName;
    json['nationalId'] = nationalId;
    json['fromDate'] = fromDate;
    json['toDate'] = toDate;
    json['totalDays'] = totalDays;
    if (data != null) {
      json['data'] = data!.map((e) => e.toJson()).toList();
    }
    return json;
  }
}

class DataDetails {
  String? date;
  String? checkInTime;
  String? checkOutTime;
  double? workingHours;
  double? checkInDistance;
  double? checkOutDistance;
  bool? isCheckInValid;
  bool? isCheckOutValid;
  String? placeName;

  DataDetails({
    this.date,
    this.checkInTime,
    this.checkOutTime,
    this.workingHours,
    this.checkInDistance,
    this.checkOutDistance,
    this.isCheckInValid,
    this.isCheckOutValid,
    this.placeName,
  });

  factory DataDetails.fromJson(Map<String, dynamic> json) {
    return DataDetails(
      date: json['date'],
      checkInTime: json['checkInTime'],
      checkOutTime: json['checkOutTime'],
      workingHours: (json['workingHours'] as num?)?.toDouble(),
      checkInDistance: (json['checkInDistance'] as num?)?.toDouble(),
      checkOutDistance: (json['checkOutDistance'] as num?)?.toDouble(),
      isCheckInValid: json['isCheckInValid'],
      isCheckOutValid: json['isCheckOutValid'],
      placeName: json['placeName'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['date'] = date;
    json['checkInTime'] = checkInTime;
    json['checkOutTime'] = checkOutTime;
    json['workingHours'] = workingHours;
    json['checkInDistance'] = checkInDistance;
    json['checkOutDistance'] = checkOutDistance;
    json['isCheckInValid'] = isCheckInValid;
    json['isCheckOutValid'] = isCheckOutValid;
    json['placeName'] = placeName;
    return json;
  }
}

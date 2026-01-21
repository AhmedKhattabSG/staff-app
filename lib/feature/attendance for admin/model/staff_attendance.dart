class StaffAttendanceModel {
  int? employeeId;
  String? fullName;
  String? nationalId;
  String? date;
  String? time;
  dynamic distanceMeter;
  String? placeName;

  StaffAttendanceModel({
    this.employeeId,
    this.fullName,
    this.nationalId,
    this.date,
    this.time,
    this.distanceMeter,
    this.placeName,
  });

  StaffAttendanceModel.fromJson(Map<String, dynamic> json) {
    employeeId = json['employeeId'];
    fullName = json['fullName'];
    nationalId = json['nationalId'];
    date = json['date'];
    time = json['time'];
    distanceMeter = json['distanceMeter'];
    placeName = json['placeName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employeeId'] = employeeId;
    data['fullName'] = fullName;
    data['nationalId'] = nationalId;
    data['date'] = date;
    data['time'] = time;
    data['distanceMeter'] = distanceMeter;
    data['placeName'] = placeName;
    return data;
  }
}

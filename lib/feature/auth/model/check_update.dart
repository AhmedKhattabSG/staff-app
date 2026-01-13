class CheckUpdateAppModel {
  int? appDataId;
  int? facultyId;
  String? facultyName;
  bool? isUpdateExist;
  String? version;

  CheckUpdateAppModel(
      {this.appDataId,
      this.facultyId,
      this.facultyName,
      this.isUpdateExist,
      this.version});

  CheckUpdateAppModel.fromJson(Map<String, dynamic> json) {
    appDataId = json['AppDataId'];
    facultyId = json['FacultyId'];
    facultyName = json['FacultyName'];
    isUpdateExist = json['IsUpdateExist'];
    version = json['Version'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AppDataId'] = appDataId;
    data['FacultyId'] = facultyId;
    data['FacultyName'] = facultyName;
    data['IsUpdateExist'] = isUpdateExist;
    data['Version'] = version;
    return data;
  }
}

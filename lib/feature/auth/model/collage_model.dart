class CollagesModel {
  int? id;
  String? facultyCode;
  String? facultyName;
  String? baseurl;
  String? version;
  String? versionDoc;

  CollagesModel(
      {this.id,
      this.facultyCode,
      this.facultyName,
      this.baseurl,
      this.version,
      this.versionDoc});

  CollagesModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    facultyCode = json['FacultyCode'];
    facultyName = json['FacultyName'];
    baseurl = json['baseurl'];
    version = json['Version'];
    versionDoc = json['VersionDoc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['FacultyCode'] = facultyCode;
    data['FacultyName'] = facultyName;
    data['baseurl'] = baseurl;
    data['Version'] = version;
    data['VersionDoc'] = versionDoc;

    return data;
  }
}

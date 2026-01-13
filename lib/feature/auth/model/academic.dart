class AcademicModel {
  String? academicNumber;
  String? regular;
  String? sectionName;
  dynamic setCode;
  String? stageName;
  String? statusName;
  String? studentsName;
  int? rowNum;

  AcademicModel(
      {this.academicNumber,
      this.regular,
      this.sectionName,
      this.setCode,
      this.stageName,
      this.statusName,
      this.studentsName,
      this.rowNum});

  AcademicModel.fromJson(Map<String, dynamic> json) {
    academicNumber = json['Academic_Number'];
    regular = json['Regular'];
    sectionName = json['SectionName'];
    setCode = json['Set_Code'];
    stageName = json['StageName'];
    statusName = json['StatusName'];
    studentsName = json['StudentsName'];
    rowNum = json['rowNum'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Academic_Number'] = academicNumber;
    data['Regular'] = regular;
    data['SectionName'] = sectionName;
    data['Set_Code'] = setCode;
    data['StageName'] = stageName;
    data['StatusName'] = statusName;
    data['StudentsName'] = studentsName;
    data['rowNum'] = rowNum;
    return data;
  }
}

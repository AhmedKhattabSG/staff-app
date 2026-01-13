class SectionModelAcdimicNo {
  String? sectionName;
  String? sectionID;

  SectionModelAcdimicNo({this.sectionName, this.sectionID});

  SectionModelAcdimicNo.fromJson(Map<String, dynamic> json) {
    sectionName = json['SectionName'];
    sectionID = json['Section_ID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['SectionName'] = sectionName;
    data['Section_ID'] = sectionID;
    return data;
  }
}

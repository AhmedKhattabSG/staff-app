class StageModel {
  String? stageName;
  String? stageID;

  StageModel({this.stageName, this.stageID});

  StageModel.fromJson(Map<String, dynamic> json) {
    stageName = json['StageName'];
    stageID = json['Stage_ID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['StageName'] = stageName;
    data['Stage_ID'] = stageID;
    return data;
  }
}

// import 'dart:convert';

// import 'package:staff_attendance/core/Api/base_repo.dart';
// import 'package:staff_attendance/core/Api/end_points.dart';
// import 'package:staff_attendance/core/helpers/extensions.dart';
// import 'package:flutter/foundation.dart';

// class SectionRepo extends BaseRepository{
//     Future<List<SectionModel>> getSections() async {
//     List<SectionModel> sections = [];
//     var dioInstance = await dio.getDio();

//     try {
//       var response = await dioInstance.get(
//         EndPoints.getSections,
//       );

//       if (response.statusCode == 200) {
//         final String sectionResponse =
//             response.data[0]["jsonData"].toString().removeSpecialCharacters();
//         final sectionsResponseJson =
//             jsonDecode(sectionResponse) as List<dynamic>;

//         sections = sectionsResponseJson
//             .map((item) => SectionModel.fromJson(item))
//             .toList();

//         if (kDebugMode) {
//           print(sections);
//         }
//       } else {
//         if (kDebugMode) {
//           print('Error in get data: ${response.statusCode}');
//         }
//       }
//     } catch (e) {
//       if (kDebugMode) {
//         print('Exception: $e');
//       }
//     }

//     return sections;
//   }

// }

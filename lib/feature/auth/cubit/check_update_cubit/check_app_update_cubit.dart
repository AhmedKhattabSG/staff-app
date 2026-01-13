// import 'package:equatable/equatable.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:staff_attendance/core/strings/strings.dart';
// import 'package:staff_attendance/feature/auth/model/check_update.dart';
// import 'package:staff_attendance/feature/auth/widgets/check_update_bottom_sheet.dart';

// part 'check_app_update_state.dart';

// class CheckAppUpdateCubit extends Cubit<CheckAppUpdateState> {
//   CheckUpdateApp checkUpdateApp;
//   CheckAppUpdateCubit(this.checkUpdateApp) : super(CheckAppUpdateInitial());
//   static CheckAppUpdateCubit get(context) => BlocProvider.of(context);

//   List<CheckUpdateAppModel> academicResponse = [];
//   Future<void> checkUpdateAp(BuildContext context) async {
//     emit(UpdatedLoading());
//     try {
//       academicResponse = await checkUpdateApp.checkUpdateApp();

//       if (academicResponse[0].version != StringsApp.version) {
//         showUpdateBottomSheet(context);
//       }

//       emit(UpdatedSuccess1());

//       // academicDigits = academicResponse!.academicNumber;
//     } catch (e) {
//       emit(UpdatedError());
//     }
//   }
// }

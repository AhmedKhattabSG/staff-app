import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:staff_attendance/core/helper/extensions.dart';

void customAwesomeDialog({
    BuildContext? context,
    String ?message,
    DialogType ?type,
    String ?title,
    String ?btnText,
    AnimType ?animType,
    Color ?btnColor,
    int ?duration}) {
  AwesomeDialog(
    width:context!.isLandscape?230.w:350.w ,
    autoHide: Duration(seconds: duration!),
    context: context,
    dialogType: type!,
    animType: animType!,
    title: title,
    desc: message,
    btnOkText: btnText,
    btnOkOnPress: () {},
    btnOkColor: btnColor,
  ).show();
}

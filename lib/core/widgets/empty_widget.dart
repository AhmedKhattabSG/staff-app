 
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:staff_attendance/core/text/app_text.dart';
import 'package:staff_attendance/core/theming/colors.dart';

class EmptyWidget extends StatelessWidget {
  const EmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.hourglass_empty_sharp,
            size: 30,
          ),
          SizedBox(
            height: 30.h,
          ),
          Text16(
            text: "لا يوجد بيانات لعرضها",
            textColor: AppColors.black,
          ),
        ],
      ),
    );
  }
}

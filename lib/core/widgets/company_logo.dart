 
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:staff_attendance/core/text/app_text.dart';
import 'package:staff_attendance/core/theming/assets.dart';
import 'package:staff_attendance/core/theming/colors.dart';

class SmartGateLogo extends StatelessWidget {
  const SmartGateLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.bigTextColor,
      height: 120.h,
      child: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * .05,
            child: Image.asset(
              Assets.logoIcon,
              fit: BoxFit.contain,
              height: 50.sp,
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Text12(
              text: "2024© تنفيذ سمارت جيت ش.م.م",
              textColor: AppColors.black.withOpacity(.3),
            ),
          ),
        ],
      ),
    );
  }
}

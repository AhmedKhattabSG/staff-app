import 'package:staff_attendance/core/strings/strings.dart';
import 'package:staff_attendance/core/theming/colors.dart';
import 'package:staff_attendance/core/widgets/custom_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

void showUpdateBottomSheet(BuildContext context) {
  showModalBottomSheet(
    isScrollControlled: true,
    context: context,
    builder: (BuildContext context) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text14(
              text: "يوجد تحديث للتطبيق، يُرجى تنزيل النسخة الجديدة.",
              textColor: AppColors.primaryColor,
              alignment: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            Text(
              "Google play",
              style: TextStyle(
                fontSize: 14.sp, // استخدام .sp بدلاً من .w ليكون مناسبًا للنصوص
                color: AppColors.primaryColor,
              ),
            ),
            SizedBox(height: 5.h),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor:
                    WidgetStateProperty.all(AppColors.primaryColor),
              ),
              onPressed: () async {
                final Uri url = Uri.parse(StringsApp.googlePlay);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("الرابط غير متاح")),
                  );
                }
              },
              child: Text14(text: "تحديث"),
            ),
          ],
        ),
      );
    },
  );
}

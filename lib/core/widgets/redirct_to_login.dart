 

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff_attendance/core/cache_helper/cache_helper.dart';
import 'package:staff_attendance/core/helper/extensions.dart';
import 'package:staff_attendance/core/routing/routes.dart';
import 'package:staff_attendance/core/text/app_text.dart';
import 'package:staff_attendance/core/theming/colors.dart';

class RedirctToLogin {
  static void redirectToLogin(BuildContext context) {
    // Clear user data or token if necessary

    // Show a dialog to the user, preventing dismissing by tapping outside
    showDialog(
      context: context,
      barrierDismissible:
          false, // Prevents the dialog from being dismissed by tapping outside
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async =>
              false, // Prevents the dialog from being dismissed by the back button
          child: AlertDialog(
            title: const Text('تنبيه'),
            content: Text12(
              text:
                  "لقد نتهت مدة الجلسة يجب عليك تسجيل الدخول مرة اخري للحفاظ علي معلوماتك الشخصة",
              textColor: AppColors.black,
            ),
            actions: [
              TextButton(
                child: Text12(
                  text: "حسناً",
                  textColor: AppColors.black,
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  CacheHelper.clearAllData();
        
                  // Close the dialog
                  context.pushNamed(
                      Routes.loginScreen); // Navigate to login screen
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:staff_attendance/core/text/app_text.dart';
import 'package:staff_attendance/core/theming/colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  final Size preferredSize;

  final String title;
  final VoidCallback? onLeadingPressed;
  final IconData leadingIcon;

  CustomAppBar({
    super.key,
    required this.title,
    this.onLeadingPressed,
    this.leadingIcon = Icons.logout_outlined,
  }) : preferredSize = Size.fromHeight(60.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 60.h,
      leading: IconButton(
        onPressed: onLeadingPressed,
        icon: Icon(
          leadingIcon,
          size: 16.sp,
        ),
      ),
      iconTheme: const IconThemeData(color: AppColors.bigTextColor),
      backgroundColor: AppColors.primaryColor,
      title: Text14(text: title),
      centerTitle: true,
    );
  }
}

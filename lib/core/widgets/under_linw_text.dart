 
import 'package:flutter/material.dart';
import 'package:staff_attendance/core/text/app_text.dart';
import 'package:staff_attendance/core/theming/colors.dart';

class UnderLineText extends StatelessWidget {
  const UnderLineText(
      {super.key, required this.text, this.size, this.textColor});
  final String text;
  final Color? textColor;
  final double? size;
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.primaryColor, // Set the color of the line
            width: 1.0, // Set the width of the line
          ),
        ),
      ),
      child: Text12(
          text: text,
          size: size,
          weight: FontWeight.w400,
          textColor: textColor),
    );
  }
}

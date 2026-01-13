import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:staff_attendance/core/helper/app_preferences.dart';
import 'package:staff_attendance/core/helper/service_locator.dart';
 import '../theming/colors.dart';

class Text10 extends StatelessWidget {
  int? maxLines;
  double? size;
  Color? textColor;
  double? height;
  double? spacing;
  String? family;
  TextOverflow? overFlow;
  TextAlign? alignment;
  FontWeight? weight;
  TextDecorationStyle? decorationStyle;
  TextDecoration? decoration;
  Color? decorationColor;
  double? decorationThickness;

  Text10({
    super.key,
    required this.text,
    this.textColor,
    this.size,
    this.overFlow,
    this.height,
    this.family,
    this.decorationStyle,
    this.alignment,
    this.weight,
    this.maxLines,
    this.spacing,
    this.decoration,
    this.decorationColor,
    this.decorationThickness,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: getIt.get<AppPreferences>().isEnglish()
          ? GoogleFonts.poppins(
              fontSize: size ?? 10.sp,
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
              decorationColor: decorationColor,
              decoration: decoration,
              decorationThickness: decorationThickness,
            )
          : GoogleFonts.tajawal(
              fontSize: size ?? 10.sp,
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
              decorationColor: decorationColor,
              decoration: decoration,
              decorationThickness: decorationThickness,
            ),
      textAlign: alignment,
      overflow: overFlow,
      maxLines: maxLines,
      textDirection: getIt.get<AppPreferences>().isEnglish()
          ? TextDirection.ltr
          : TextDirection.rtl,
    );
  }
}

class Text12 extends StatelessWidget {
final  int? maxLines;
 final double? size;
 final Color? textColor;
final double? height;
 final double? spacing;
 final String? family;
 final TextOverflow? overFlow;
final  TextAlign? alignment;
 final FontWeight? weight;
 final TextDecorationStyle? decorationStyle;
 final TextDecoration? decoration;
  final Color? decorationColor;
 final double? decorationThickness;

  const Text12({
    super.key,
    required this.text,
    this.textColor,
    this.size,
    this.overFlow,
    this.height,
    this.family,
    this.decorationStyle,
    this.alignment,
    this.weight,
    this.maxLines,
    this.spacing,
    this.decoration,
    this.decorationColor,
    this.decorationThickness,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
      final bool isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    return Text(
      text,
      style: getIt.get<AppPreferences>().isEnglish()
          ? GoogleFonts.poppins(
              fontSize: size ?? (isLandscape?7.sp:12.sp),
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
              decorationColor: decorationColor,
              decoration: decoration,
              decorationThickness: decorationThickness,
            )
          : GoogleFonts.tajawal(
              fontSize: size ?? (isLandscape?7.sp:12.sp),
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
              decorationColor: decorationColor,
              decoration: decoration,
              decorationThickness: decorationThickness,
            ),
      textAlign: alignment,
      overflow: overFlow,
      maxLines: maxLines,
      textDirection: getIt.get<AppPreferences>().isEnglish()
          ? TextDirection.ltr
          : TextDirection.rtl,
    );
  }
}

class Text14 extends StatelessWidget {
  int? maxLines;
  double? size;
  Color? textColor;
  double? height;
  double? spacing;
  String? family;
  TextOverflow? overFlow;
  TextAlign? alignment;
  FontWeight? weight;
  TextDecorationStyle? decorationStyle;
  TextDecoration? decoration;
  Color? decorationColor;
  double? decorationThickness;

  Text14({
    super.key,
    required this.text,
    this.textColor,
    this.size,
    this.overFlow,
    this.height,
    this.family,
    this.decorationStyle,
    this.alignment,
    this.weight,
    this.maxLines,
    this.spacing,
    this.decoration,
    this.decorationColor,
    this.decorationThickness,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
      final bool isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    return Text(
      text,
      style: getIt.get<AppPreferences>().isEnglish()
          ? GoogleFonts.poppins(
              fontSize: size ?? (isLandscape?7.sp:14),
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
              decorationColor: decorationColor,
              decoration: decoration,
              decorationThickness: decorationThickness,
            )
          : GoogleFonts.tajawal(
              fontSize: size ?? (isLandscape?7.sp:14),
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
              decorationColor: decorationColor,
              decoration: decoration,
              decorationThickness: decorationThickness,
            ),
      textAlign: alignment,
      overflow: overFlow,
      maxLines: maxLines,
      textDirection: getIt.get<AppPreferences>().isEnglish()
          ? TextDirection.ltr
          : TextDirection.rtl,
    );
  }
}

class Text16 extends StatelessWidget {
  int? maxLines;
  double? size;
  Color? textColor;
  double? height;
  double? spacing;
  String? family;
  TextOverflow? overFlow;
  TextAlign? alignment;
  FontWeight? weight;
  TextDecorationStyle? decorationStyle;
  Text16({
    super.key,
    required this.text,
    this.textColor,
    this.size,
    this.overFlow,
    this.height,
    this.family,
    this.decorationStyle,
    this.alignment,
    this.weight,
    this.maxLines,
    this.spacing,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: getIt.get<AppPreferences>().isEnglish()
          ? GoogleFonts.poppins(
              fontSize: size ?? 16.sp,
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
            )
          : GoogleFonts.tajawal(
              fontSize: size ?? 16.sp,
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
            ),
      textAlign: alignment,
      overflow: overFlow,
      maxLines: maxLines,
      textDirection: getIt.get<AppPreferences>().isEnglish()
          ? TextDirection.ltr
          : TextDirection.rtl,
    );
  }
}

class Text18 extends StatelessWidget {
  int? maxLines;
  double? size;
  Color? textColor;
  double? height;
  double? spacing;
  String? family;
  TextOverflow? overFlow;
  TextAlign? alignment;
  FontWeight? weight;
  TextDecorationStyle? decorationStyle;
  Text18({
    super.key,
    required this.text,
    this.textColor,
    this.size,
    this.overFlow,
    this.height,
    this.family,
    this.decorationStyle,
    this.alignment,
    this.weight,
    this.maxLines,
    this.spacing,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: getIt.get<AppPreferences>().isEnglish()
          ? GoogleFonts.poppins(
              fontSize: size ?? 18.sp,
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
            )
          : GoogleFonts.tajawal(
              fontSize: size ?? 18.sp,
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
            ),
      textAlign: alignment,
      overflow: overFlow,
      maxLines: maxLines,
      textDirection: getIt.get<AppPreferences>().isEnglish()
          ? TextDirection.ltr
          : TextDirection.rtl,
    );
  }
}

class Text20 extends StatelessWidget {
  int? maxLines;
  double? size;
  Color? textColor;
  double? height;
  double? spacing;
  String? family;
  TextOverflow? overFlow;
  TextAlign? alignment;
  FontWeight? weight;
  TextDecorationStyle? decorationStyle;
  Text20({
    super.key,
    required this.text,
    this.textColor,
    this.size,
    this.overFlow,
    this.height,
    this.family,
    this.decorationStyle,
    this.alignment,
    this.weight,
    this.maxLines,
    this.spacing,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: getIt.get<AppPreferences>().isEnglish()
          ? GoogleFonts.poppins(
              fontSize: size ?? 20.sp,
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
            )
          : GoogleFonts.tajawal(
              fontSize: size ?? 20.sp,
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
            ),
      textAlign: alignment,
      overflow: overFlow,
      maxLines: maxLines,
      textDirection: getIt.get<AppPreferences>().isEnglish()
          ? TextDirection.ltr
          : TextDirection.rtl,
    );
  }
}

class Text22 extends StatelessWidget {
  int? maxLines;
  double? size;
  Color? textColor;
  double? height;
  double? spacing;
  String? family;
  TextOverflow? overFlow;
  TextAlign? alignment;
  FontWeight? weight;
  TextDecorationStyle? decorationStyle;
  Text22({
    super.key,
    required this.text,
    this.textColor,
    this.size,
    this.overFlow,
    this.height,
    this.family,
    this.decorationStyle,
    this.alignment,
    this.weight,
    this.maxLines,
    this.spacing,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: getIt.get<AppPreferences>().isEnglish()
          ? GoogleFonts.poppins(
              fontSize: size ?? 22.sp,
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
            )
          : GoogleFonts.tajawal(
              fontSize: size ?? 22.sp,
              fontWeight: weight ?? FontWeight.w400,
              color: textColor ?? AppColors.black,
              // (Theme.of(context).brightness == Brightness.light
              //     ? Colors.black
              //     : Colors.white),
              height: height,
              letterSpacing: spacing,
              decorationStyle: decorationStyle,
            ),
      textAlign: alignment,
      overflow: overFlow,
      maxLines: maxLines,
      textDirection: getIt.get<AppPreferences>().isEnglish()
          ? TextDirection.ltr
          : TextDirection.rtl,
    );
  }
}

class Text24 extends StatelessWidget {
  int? maxLines;
  double? size;
  Color? textColor;
  double? height;
  double? spacing;
  String? family;
  TextOverflow? overFlow;
  TextAlign? alignment;
  FontWeight? weight;
  TextDecorationStyle? decorationStyle;
  Text24({
    super.key,
    required this.text,
    this.textColor,
    this.size,
    this.overFlow,
    this.height,
    this.family,
    this.decorationStyle,
    this.alignment,
    this.weight,
    this.maxLines,
    this.spacing,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: getIt.get<AppPreferences>().isEnglish()
          ? GoogleFonts.poppins(
        fontSize: size ?? 24.sp,
        fontWeight: weight ?? FontWeight.w400,
        color: textColor ?? AppColors.black,
        // (Theme.of(context).brightness == Brightness.light
        //     ? Colors.black
        //     : Colors.white),
        height: height,
        letterSpacing: spacing,
        decorationStyle: decorationStyle,
      )
          : GoogleFonts.tajawal(
        fontSize: size ?? 24.sp,
        fontWeight: weight ?? FontWeight.w400,
        color: textColor ?? AppColors.black,
        // (Theme.of(context).brightness == Brightness.light
        //     ? Colors.black
        //     : Colors.white),
        height: height,
        letterSpacing: spacing,
        decorationStyle: decorationStyle,
      ),
      textAlign: alignment,
      overflow: overFlow,
      maxLines: maxLines,
      textDirection: getIt.get<AppPreferences>().isEnglish()
          ? TextDirection.ltr
          : TextDirection.rtl,
    );
  }
}

class Text26 extends StatelessWidget {
  int? maxLines;
  double? size;
  Color? textColor;
  double? height;
  double? spacing;
  String? family;
  TextOverflow? overFlow;
  TextAlign? alignment;
  FontWeight? weight;
  TextDecorationStyle? decorationStyle;
  Text26({
    super.key,
    required this.text,
    this.textColor,
    this.size,
    this.overFlow,
    this.height,
    this.family,
    this.decorationStyle,
    this.alignment,
    this.weight,
    this.maxLines,
    this.spacing,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: getIt.get<AppPreferences>().isEnglish()
          ? GoogleFonts.poppins(
        fontSize: size ?? 26.sp,
        fontWeight: weight ?? FontWeight.w400,
        color: textColor ?? AppColors.black,
        // (Theme.of(context).brightness == Brightness.light
        //     ? Colors.black
        //     : Colors.white),
        height: height,
        letterSpacing: spacing,
        decorationStyle: decorationStyle,
      )
          : GoogleFonts.tajawal(
        fontSize: size ?? 26.sp,
        fontWeight: weight ?? FontWeight.w400,
        color: textColor ?? AppColors.black,
        // (Theme.of(context).brightness == Brightness.light
        //     ? Colors.black
        //     : Colors.white),
        height: height,
        letterSpacing: spacing,
        decorationStyle: decorationStyle,
      ),
      textAlign: alignment,
      overflow: overFlow,
      maxLines: maxLines,
      textDirection: getIt.get<AppPreferences>().isEnglish()
          ? TextDirection.ltr
          : TextDirection.rtl,
    );  }
}

class Text28 extends StatelessWidget {
  int? maxLines;
  double? size;
  Color? textColor;
  double? height;
  double? spacing;
  String? family;
  TextOverflow? overFlow;
  TextAlign? alignment;
  FontWeight? weight;
  bool isItalic;

  TextDecorationStyle? decorationStyle;
  Text28({
    super.key,
    required this.text,
    this.textColor,
    this.size,
    this.overFlow,
    this.height,
    this.family,
    this.decorationStyle,
    this.alignment,
    this.weight,
    this.maxLines,
    this.spacing,
    this.isItalic = false,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: getIt.get<AppPreferences>().isEnglish()
          ? GoogleFonts.poppins(
        fontSize: size ?? 28.sp,
        fontWeight: weight ?? FontWeight.w400,
        color: textColor ?? AppColors.black,
        // (Theme.of(context).brightness == Brightness.light
        //     ? Colors.black
        //     : Colors.white),
        height: height,
        letterSpacing: spacing,
        decorationStyle: decorationStyle,
      )
          : GoogleFonts.tajawal(
        fontSize: size ?? 28.sp,
        fontWeight: weight ?? FontWeight.w400,
        color: textColor ?? AppColors.black,
        // (Theme.of(context).brightness == Brightness.light
        //     ? Colors.black
        //     : Colors.white),
        height: height,
        letterSpacing: spacing,
        decorationStyle: decorationStyle,
      ),
      textAlign: alignment,
      overflow: overFlow,
      maxLines: maxLines,
      textDirection: getIt.get<AppPreferences>().isEnglish()
          ? TextDirection.ltr
          : TextDirection.rtl,
    );  }
}

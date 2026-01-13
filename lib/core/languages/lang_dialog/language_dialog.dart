import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:staff_attendance/core/helper/app_preferences.dart';
import 'package:staff_attendance/core/helper/extensions.dart';
import 'package:staff_attendance/core/helper/service_locator.dart';
import 'package:staff_attendance/core/languages/language_cubit/language_cubit.dart';
import 'package:staff_attendance/core/languages/language_cubit/language_state.dart';
import 'package:staff_attendance/core/text/app_text.dart';
import 'package:staff_attendance/core/theming/assets.dart';
import 'package:staff_attendance/core/theming/colors.dart';

class LanguageDialog extends StatelessWidget {
  const LanguageDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: BlocProvider(
        create: (context) => LanguageCubit(),
        child: BlocBuilder<LanguageCubit, LanguageState>(
          builder: (context, state) {
            var langCubit = LanguageCubit.get(context);
            return Container(
               width:context.isLandscape?120.w:10.w ,
              margin: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text14(text: "choose Language".tr()),
                  GestureDetector(
                    onTap: () {
                      langCubit
                          .changeLanguage(context, language: 'ar')
                          .then((value) => context.pop());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: !getIt.get<AppPreferences>().isEnglish()
                              ? AppColors.primaryColor
                              : AppColors.grey,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      height:context.isLandscape? 50:40,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text12(
                                text: 'arabic'.tr(),
                                textColor: Colors.white,
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                                Image.asset(Assets.egyptIcon, width:context.isLandscape? 20.w:25.w,height:context.isLandscape?15.w: 25.h,)
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      langCubit
                          .changeLanguage(context, language: 'en')
                          .then((value) => context.pop());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: getIt.get<AppPreferences>().isEnglish()
                              ? AppColors.primaryColor
                              : AppColors.grey,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      height:context.isLandscape? 50:40,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text12(
                                  text: 'english'.tr(),
                                  textColor: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                            Image.asset(Assets.englandIcon,width:context.isLandscape? 20.w:25.w,height:context.isLandscape?15.w: 25.h,)
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 15,
      ),
      backgroundColor: AppColors.black,
      surfaceTintColor: AppColors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text16(
        text: 'choose Language'.tr(),
        size:context.isLandscape?10.sp:16.sp ,
        textColor: AppColors.bigTextColor,
        alignment: TextAlign.center,
      ),
    );
  }
}

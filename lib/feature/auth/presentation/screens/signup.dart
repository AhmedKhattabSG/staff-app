import 'package:flutter/services.dart';
import 'package:staff_attendance/core/cache_helper/cache_helper.dart';
import 'package:staff_attendance/core/cache_helper/cache_values.dart';
import 'package:staff_attendance/core/helper/extensions.dart';
import 'package:staff_attendance/core/strings/strings.dart';
import 'package:staff_attendance/core/text/app_text.dart';
import 'package:staff_attendance/core/theming/assets.dart';
import 'package:staff_attendance/core/theming/colors.dart';
import 'package:staff_attendance/core/widgets/custom_appbar.dart';
import 'package:staff_attendance/core/widgets/custom_button.dart';
import 'package:staff_attendance/core/widgets/custom_text_form_field.dart';
import 'package:staff_attendance/feature/auth/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/routing/routes.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<SignUpScreen> {
  final TextEditingController fullName = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController nationalIdCnt = TextEditingController();
  final TextEditingController phoneNumber = TextEditingController();

  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    CacheHelper.saveData(key: CacheKeys.versionApp, value: StringsApp.version);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formkey,
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            iconTheme: IconThemeData(color: AppColors.grey),
            title: Text18(
              text: "انشاء حساب",
              textColor: AppColors.bigTextColor,
            ),
            backgroundColor: AppColors.primaryColor,
            centerTitle: true,
          ),
          body: BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              var authCubit = AuthCubit.get(context);
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 25.w),
                child: SingleChildScrollView(
                  child: Column(
                    // spacing: 20.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 50.h),
                      Text12(
                        text: "الرقم القومي",
                        textColor: AppColors.textLogin,
                        weight: FontWeight.w600,
                      ),
                      SizedBox(height: 2.h),
                      CustomTextFormField(
                        validator: (val) {
                          if (val!.isEmpty || val.length != 14) {
                            return "يجب ادخال الرقم القومي مكون من 14 رقم";
                          }
                        },
                        maxLength: 14,

                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9,;]')),
                        ],
                        controller: nationalIdCnt,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderColor: AppColors.grey1,
                      ),
                      SizedBox(height: 20.h),
                      Text12(
                        text: "الاسم",
                        weight: FontWeight.w600,
                        textColor: AppColors.textLogin,
                      ),
                      CustomTextFormField(
                        validator: (val) {
                          if (val!.isEmpty) {
                            return "يجب ادخال الاسم";
                          }
                        },
                        controller: fullName,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderColor: AppColors.grey1,
                      ),
                      SizedBox(height: 20.h),
                      Text12(
                        text: "رقم الهاتف",
                        weight: FontWeight.w600,
                        textColor: AppColors.textLogin,
                      ),
                      CustomTextFormField(
                        maxLength: 11,
                        validator: (val) {
                          if (val!.isEmpty || val.length != 11) {
                            return " يجب ادخال رقم الهاتف";
                          }
                        },
                        controller: phoneNumber,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderColor: AppColors.grey1,
                      ),

                      SizedBox(height: 20.h),
                      Text12(
                        text: "كلمة المرور",
                        weight: FontWeight.w600,
                        textColor: AppColors.textLogin,
                      ),
                      SizedBox(height: 2.h),

                      CustomTextFormField(
                        validator: (val) {
                          if (val!.isEmpty || val.length < 8) {
                            return "يجب ان يكون كلمة المرور 8 ارقام ع الاقل";
                          }
                        },
                        obscureText: !authCubit.isPasswordShown,
                        controller: passController,
                        inputFormatters: const [],
                        suffixIcon: Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: IconButton(
                            onPressed: () {
                              authCubit.toggleShowPassword();
                            },
                            icon: Icon(
                              authCubit.isPasswordShown
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: AppColors.grey1.withOpacity(.5),
                            ),
                          ),
                        ),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderColor: AppColors.grey1,
                      ),
                      const SizedBox(height: 10),
                      SizedBox(height: 70.h),
                      BlocConsumer<AuthCubit, AuthState>(
                        listener: (context, state) {
                          if (state is LoginSuccess) {
                            context.pushNamedAndRemoveUntil(
                              Routes.loginScreen,
                              (route) => false,
                            );
                          }
                        },
                        builder: (context, state) {
                          var cubit = AuthCubit.get(context);

                          return CustomButton(
                            text: 'انشاء',
                            color: AppColors.primaryColor,
                            //  fontSize:med ,
                            borderRadius: 10,
                            onPressed: () {
                              if (formkey.currentState!.validate()) {
                                cubit.signUp(
                                  nationalID: nationalIdCnt.text,
                                  password: passController.text,
                                  fullName: fullName.text,
                                  phoneNumber: phoneNumber.text,
                                  context: context,
                                );
                              }
                            },
                          );
                        },
                      ),
                      SizedBox(height: 20.h),
                      CustomButton(
                        onPressed: () {
                          context.pop();
                        },
                        color: AppColors.grey,
                        text: "تسجيل دخول ",
                        textColor: AppColors.black,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

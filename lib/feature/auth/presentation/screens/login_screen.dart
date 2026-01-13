import 'package:flutter/services.dart';
import 'package:staff_attendance/core/cache_helper/cache_helper.dart';
import 'package:staff_attendance/core/cache_helper/cache_values.dart';
import 'package:staff_attendance/core/helper/extensions.dart';
import 'package:staff_attendance/core/strings/strings.dart';
import 'package:staff_attendance/core/text/app_text.dart';
import 'package:staff_attendance/core/theming/assets.dart';
import 'package:staff_attendance/core/theming/colors.dart';
import 'package:staff_attendance/core/widgets/custom_button.dart';
import 'package:staff_attendance/core/widgets/custom_text_form_field.dart';
import 'package:staff_attendance/feature/auth/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/routing/routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController idController = TextEditingController();

  final TextEditingController passController = TextEditingController();

  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    CacheHelper.saveData(key: CacheKeys.versionApp, value: StringsApp.version);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
        // 🔹 هنا بنخرج من التطبيق نهائيًا
        SystemNavigator.pop();
        return false; // منع أي navigation افتراضي
      },
      child: Form(
        key: formkey,
        child: SafeArea(
          child: Scaffold(
            body: BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                var authCubit = AuthCubit.get(context);
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25.w),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 30.h),
                        const SizedBox(
                          width: double.infinity,
                          child: Image(
                            image: AssetImage(Assets.logoIcon),
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(height: 25.h),
      
                        Text12(
                          text: "الرقم القومي",
                          textColor: AppColors.textLogin,
                          weight: FontWeight.w600,
                        ),
                        SizedBox(height: 2.h),
                        CustomTextFormField(
                          maxLength: 14,
      
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'[0-9,;]')),
                          ],
                          controller: idController,
                          borderRadius: const BorderRadius.all(
                            Radius.circular(10),
                          ),
                          borderColor: AppColors.grey1,
                        ),
                        SizedBox(height: 30.h),
                        Text12(
                          text: "كلمة المرور",
                          weight: FontWeight.w600,
                          textColor: AppColors.textLogin,
                        ),
                        SizedBox(height: 2.h),
                        CustomTextFormField(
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
                                Routes.homeScreen,
                                (route) => false,
                              );
                            }
                          },
                          builder: (context, state) {
                            var cubit = AuthCubit.get(context);
      
                            return CustomButton(
                              text: 'تسجيل الدخول',
                              color: AppColors.primaryColor,
                              //  fontSize:med ,
                              borderRadius: 10,
                              onPressed: () {
                                if (formkey.currentState!.validate()) {
                                  cubit.login(
                                    idController.text,
                                    passController.text,
                                    context,
                                  );
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(height: 20.h),
                        CustomButton(
                          onPressed: () {
                            context.pushNamed(Routes.signUpScreen);
                          },
                          color: AppColors.grey,
                          text: "انشاء حساب",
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
      ),
    );
  }
}

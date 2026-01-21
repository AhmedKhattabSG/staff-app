import 'package:easy_localization/easy_localization.dart';
import 'package:staff_attendance/core/cache_helper/cache_helper.dart';
import 'package:staff_attendance/core/cache_helper/cache_values.dart';
import 'package:staff_attendance/core/utils/easy_loading.dart';

import 'package:staff_attendance/core/utils/flutter_toast.dart';

import 'package:staff_attendance/feature/auth/repository/auth_repository.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthRepository authRepository;
  AuthCubit(this.authRepository) : super(AuthInitial());
  static AuthCubit get(context) => BlocProvider.of(context);
  bool isPasswordShown = false;

  void toggleShowPassword() {
    isPasswordShown = !isPasswordShown;
    emit(ShowPasswordsuccess());
  }

  Future login(String nationalID, String password, BuildContext context) async {
    emit(LoginLoading());
    showLoading();
    await authRepository
        .login(nationalID: nationalID, password: password)
        .then(
          (value) => value.fold(
            (error) {
              hideLoading();
              ToastManager.showErrorToast(
                "تسجيل الدخول".tr(),
                context,
                "فشل في تسجيل الدخول".tr(),
              );
              emit(LoginError());
            },
            (map) {
              hideLoading();

              CacheHelper.saveData(
                key: CacheKeys.userToken,
                value: map['token'],
              );
                CacheHelper.saveData(
                key: CacheKeys.isAdmin,
                value: map['isAdmin'],
              );
              CacheHelper.saveData(
                key: CacheKeys.fullName,
                value: map['fullName'],
              );

              CacheHelper.saveData(
                key: CacheKeys.userId,
                value: map['employeeId'],
              );

              ToastManager.showSuccessToast(
                "تسجيل دخول".tr(),
                context,
                "نجح تسجيل الدخول".tr(),
              );
              emit(LoginSuccess());
              hideLoading();
            },
          ),
        );
  }

  Future signUp({
    required String nationalID,
    required String password,
    required String fullName,
    required String phoneNumber,
    BuildContext? context,
  }) async {
    emit(LoginLoading());
    showLoading();
    await authRepository
        .signUp(
          nationalID: nationalID,
          password: password,
          fullName: fullName,
          phoneNumber: phoneNumber,
        )
        .then(
          (value) => value.fold(
            (error) {
              hideLoading();
              ToastManager.showErrorToast(
                "انشاء حساب",
                context,

                "خطأ في انشاء الحساب",
              );
              emit(LoginError());
            },
            (map) {
              hideLoading();

              ToastManager.showSuccessToast(
                "انشاء حساب",
                context,
                "نجح انشاء الحساب",
              );
              emit(LoginSuccess());
              hideLoading();
            },
          ),
        );
  }
}

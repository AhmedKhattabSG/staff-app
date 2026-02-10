import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:staff_attendance/core/cache_helper/cache_helper.dart';
import 'package:staff_attendance/core/cache_helper/cache_values.dart';
import 'package:staff_attendance/core/helper/extensions.dart';
import 'package:staff_attendance/core/helper/split.dart';
import 'package:staff_attendance/core/routing/routes.dart';
import 'package:staff_attendance/core/text/app_text.dart';
import 'package:staff_attendance/core/theming/colors.dart';
import 'package:staff_attendance/core/widgets/company_logo.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/bloc/cubit/staff_attendance_cubit.dart';
import 'package:staff_attendance/feature/home/bloc/cubit/check_in_cubit.dart';
import 'package:staff_attendance/feature/home/widgets/date_range_picker.dart';
import 'package:staff_attendance/feature/home/widgets/staff_table.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<StaffAttendanceCubit>();
    return WillPopScope(
      onWillPop: () async {
        // 🔹 هنا بنخرج من التطبيق نهائيًا
        SystemNavigator.pop();
        return false; // منع أي navigation افتراضي
      },
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            toolbarHeight: 70.h,
            leading: IconButton(
              onPressed: () {
                CacheHelper.clearAllData();
                context.pushNamedAndRemoveUntil(
                  Routes.loginScreen,
                  (route) => false,
                );
              },
              icon: Icon(Icons.logout, color: AppColors.bigTextColor),
            ),

            iconTheme: IconThemeData(color: AppColors.grey),
            title: Text18(
              text: "الصفحة الرئيسية",
              textColor: AppColors.bigTextColor,
            ),
            backgroundColor: AppColors.primaryColor,
            centerTitle: true,
          ),

          body: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 10,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Text14(text: " مرحبا بك يا ", textColor: AppColors.black),
                      Text16(
                        text: SplitName.getFirstTwoNames(
                          CacheHelper.getData(key: CacheKeys.fullName) ?? "",
                        ),
                        textColor: AppColors.primaryColor,
                        weight: FontWeight.bold,
                      ),
                      const Spacer(),
                    ],
                  ),
                  SizedBox(height: 60),
                  // Spacer(),
                  CacheHelper.getData(key: CacheKeys.isAdmin) == true
                      ? SimpleDateRange()
                      : SizedBox(),
                  SizedBox(height: 20),
                  CacheHelper.getData(key: CacheKeys.isAdmin) == true
                      ? BlocBuilder<StaffAttendanceCubit, StaffAttendanceState>(
                          builder: (context, state) {
                            if (state is StaffAttendanceLoading) {
                              return Center(child: CircularProgressIndicator());
                            }
                            if (state is StaffAttendanceError) {
                              return Center(
                                child: Text16(
                                  text: "حدث خطأ",
                                  textColor: AppColors.black,
                                ),
                              );
                            }
                            if (state is StaffAttendanceEmpty) {
                              return Center(
                                child: Text16(
                                  text: "لا يوجد  بيانات لعرضها",
                                  textColor: AppColors.black,
                                ),
                              );
                            }
                            if (state is StaffAttendanceSuccess) {
                              return EmployeesTable(
                                employees: context
                                    .read<StaffAttendanceCubit>()
                                    .staffReport!
                                    .data!,
                                fromDate: cubit.selectedDateFrom!,
                                toDate: cubit.selectedDateTo!,
                              );
                            } else {
                              return Text16(
                                text: "حدد الفترة",
                                textColor: AppColors.black,
                              );
                            }
                          },
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [AttendanceButton(), CheckOutButton()],
                        ),
                  Spacer(),
                  SmartGateLogo(),
                  Text("version:1.0.3"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    // return WillPopScope(
    //   onWillPop: () async => false,
    //   child: SafeArea(child: Scaffold(body: Center(child: Text("data"),),)));
  }
}

class CheckOutButton extends StatefulWidget {
  const CheckOutButton({super.key});

  @override
  State<CheckOutButton> createState() => _CheckOutButtonState();
}

class _CheckOutButtonState extends State<CheckOutButton> {
  bool isRegistered = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CheckInCubit, CheckInState>(
      listener: (context, state) {
        if (state is CheckInSuccess) {
          setState(() {
            isRegistered = true;
          });
        }
      },
      builder: (context, state) {
        return GestureDetector(
          onTap: isRegistered
              ? null
              : () {
                  context.read<CheckInCubit>().checkOut(context: context);
                },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            width: 120,
            height: 100,
            decoration: BoxDecoration(
              color: isRegistered ? Colors.red : AppColors.blue,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 600),
                child: Text16(
                  alignment: TextAlign.center,
                  text: isRegistered ? "تم تسجيل الانصراف" : "انصراف",
                  key: ValueKey(isRegistered),
                  textColor: AppColors.scaffoldBackground,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class AttendanceButton extends StatefulWidget {
  const AttendanceButton({super.key});

  @override
  State<AttendanceButton> createState() => _AttendanceButtonState();
}

class _AttendanceButtonState extends State<AttendanceButton> {
  bool isRegistered = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CheckInCubit, CheckInState>(
      listener: (context, state) {
        if (state is CheckInSuccess) {
          setState(() {
            isRegistered = true;
          });
        }
      },
      builder: (context, state) {
        return GestureDetector(
          onTap: isRegistered
              ? null
              : () {
                  context.read<CheckInCubit>().checkIn(context);
                },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            width: 120,
            height: 100,
            decoration: BoxDecoration(
              color: isRegistered ? Colors.green : AppColors.blue,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 600),
                child: Text16(
                  alignment: TextAlign.center,
                  text: isRegistered ? "تم تسجيل الحضور" : "تسجيل حضور",
                  key: ValueKey(isRegistered),
                  textColor: AppColors.scaffoldBackground,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

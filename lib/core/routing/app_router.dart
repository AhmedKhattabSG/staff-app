import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:page_transition/page_transition.dart';
import 'package:staff_attendance/core/helper/service_locator.dart';
import 'package:staff_attendance/core/languages/language_cubit/language_cubit.dart';
import 'package:staff_attendance/core/routing/args.dart';
import 'package:staff_attendance/core/routing/routes.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/bloc/cubit/staff_attendance_cubit.dart';
import 'package:staff_attendance/feature/auth/cubit/auth_cubit.dart';
import 'package:staff_attendance/feature/auth/presentation/screens/login_screen.dart';
import 'package:staff_attendance/feature/auth/presentation/screens/signup.dart';
import 'package:staff_attendance/feature/home/bloc/cubit/check_in_cubit.dart';
import 'package:staff_attendance/feature/home/presentation/screen/attendance_detial.dart';

import 'package:staff_attendance/feature/home/presentation/screen/home_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.attendanceDetial:
        var arg = settings.arguments as AttendanceDetailsArgs;
        return PageTransition(
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => StaffAttendanceCubit(getIt.get())
                  ..getStaffDetails(
                    fromDate: arg.fromDate,
                    toDate: arg.toDate,
                    id: arg.id,
                  ),
              ),
            ],
            child: AttendanceDetial(employeeName: arg.name),
          ),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );

      case Routes.signUpScreen:
        return PageTransition(
          child: MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => AuthCubit(getIt.get())),
            ],
            child: const SignUpScreen(),
          ),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case Routes.loginScreen:
        return PageTransition(
          child: MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => LanguageCubit()),
              BlocProvider(create: (context) => AuthCubit(getIt.get())),
            ],
            child: const LoginScreen(),
          ),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );

      case Routes.homeScreen:
        return PageTransition(
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => StaffAttendanceCubit(getIt.get()),
              ),
              BlocProvider(
                create: (context) => CheckInCubit(checkInRepo: getIt.get()),
              ),
            ],
            child: const HomeScreen(),
          ),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("no route define "))),
        );
    }
  }
}

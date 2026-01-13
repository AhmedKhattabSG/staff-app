import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:staff_attendance/core/Api/end_points.dart';
import 'package:staff_attendance/core/cache_helper/cache_helper.dart';
import 'package:staff_attendance/core/helper/app_preferences.dart';
import 'package:staff_attendance/core/helper/service_locator.dart';
import 'package:staff_attendance/core/routing/app_router.dart';
import 'package:staff_attendance/core/utils/bloc_observer.dart';
import 'package:staff_attendance/core/languages/languages.dart';
import 'package:staff_attendance/core/utils/themes.dart';
import 'package:toastification/toastification.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = MyBlocObserver();
  await EasyLocalization.ensureInitialized();
  CacheHelper.init();
  ServicesLocator().init();

  runApp(
    EasyLocalization(
      supportedLocales: const [arabicLocale, englishLocale],
      fallbackLocale: const Locale('ar'),
      startLocale: const Locale('ar'),
      path: localizationPath,
      saveLocale: true,
      child: MyApp(appRouter: AppRouter()),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.appRouter});
  final AppRouter appRouter;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 810),
      minTextAdapt: true,
      builder: (_, child) {
        return ToastificationWrapper(
          child: MaterialApp(
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            title: 'Dr Smart Attendance',
            debugShowCheckedModeBanner: false,
            theme: lightTheme,
            onGenerateRoute: widget.appRouter.generateRoute,
            initialRoute: CacheHelper.initialRoute(),

            // 🔥 أهم جزء: تثبيت textScaleFactor = 1
            builder: (context, widgetChild) {
              final mediaQuery = MediaQuery.of(context);

              return MediaQuery(
                data: mediaQuery.copyWith(
                  textScaleFactor: 1.0, // إصلاح كبر/صغر الخط على iOS الحقيقي
                ),

                // نحافظ على EasyLoading
                child: EasyLoading.init()(context, widgetChild),
              );
            },

            home: child,
          ),
        );
      },
    );
  }
}

void setPreferredOrientation() {
  // هنا نستخدم `window.physicalSize` لحساب العرض والطول
  final size =
      WidgetsBinding.instance.platformDispatcher.views.first.physicalSize;
  final double width =
      size.width /
      WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;
  final double height =
      size.height /
      WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;

  // إذا كان عرض الشاشة أكبر من 600 بكسل، نعتبره تابلت ونحدد landscape
  if (width > 600) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  } else {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }
}

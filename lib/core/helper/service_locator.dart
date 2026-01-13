import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:staff_attendance/core/Api/dio_factory.dart';
import 'package:staff_attendance/core/helper/app_preferences.dart';
import 'package:staff_attendance/core/helper/network_info.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:staff_attendance/feature/auth/repository/auth_repository.dart';
import 'package:staff_attendance/feature/home/repo/checkin_repo.dart';

final getIt = GetIt.instance;

class ServicesLocator {
  void init() async {
    ///Dio Factory
    getIt.registerLazySingleton<DioFactory>(() => DioFactory(getIt.get()));

    ///App Preferences
    getIt.registerLazySingleton<AppPreferences>(() => AppPreferences(getIt()));

    ///Shared Preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    getIt.registerFactory<SharedPreferences>(() => sharedPreferences);

    /// Network info
    getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(getIt()));

    /// Network Connection checker
    getIt.registerLazySingleton<InternetConnectionChecker>(
      () => InternetConnectionChecker(),
    );
    getIt.registerLazySingleton<AuthRepository>(() => AuthRepository());
    getIt.registerLazySingleton<CheckInRepo>(() => CheckInRepo());
  }
}

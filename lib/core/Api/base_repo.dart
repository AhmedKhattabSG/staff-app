 import 'package:staff_attendance/core/Api/dio_factory.dart';
import 'package:staff_attendance/core/helper/network_info.dart';
import 'package:staff_attendance/core/helper/service_locator.dart';


abstract class BaseRepository{
  late NetworkInfo networkInfo;
  late DioFactory dio;

  BaseRepository(){
    networkInfo=getIt.get<NetworkInfo>();
    dio=getIt.get<DioFactory>();
  }
}
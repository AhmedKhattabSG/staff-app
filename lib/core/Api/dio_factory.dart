import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:staff_attendance/core/Api/end_points.dart';
import 'package:staff_attendance/core/cache_helper/cache_helper.dart';
import 'package:staff_attendance/core/cache_helper/cache_values.dart';
import 'package:staff_attendance/core/helper/app_preferences.dart';
import 'package:staff_attendance/core/helper/network_info.dart';
import 'package:staff_attendance/core/helper/service_locator.dart';
import 'package:staff_attendance/core/utils/easy_loading.dart';
import 'package:staff_attendance/core/utils/flutter_toast.dart';
import 'package:staff_attendance/core/widgets/redirct_to_login.dart';
import 'package:staff_attendance/main.dart';
import 'package:http/http.dart' as http;


const String applicationJson = 'application/json';
const String contentType = 'content-type';
const String accept = 'accept';
const String authorization = 'authorization';
const String defaultLanguage = 'language';

class DioFactory {
  final AppPreferences _appPreferences;

  DioFactory(this._appPreferences);

  Future<Dio> getDio({bool withToken = true}) async {
    Dio dio = Dio();
    // String language=await _appPreferences.getAppLanguage();

    Map<String, String> headers = {
      contentType: applicationJson,
      accept: applicationJson,
      authorization: withToken
          ? 'Bearer ${CacheHelper.getData(key: CacheKeys.userToken)}'
          : "",
    };

    dio.options = BaseOptions(
      // queryParameters: {
      //   'lang':language
      // },
     baseUrl: EndPoints.baseUrl,
   //   baseUrl: "https://educationapi.mygatein.com/",
      receiveDataWhenStatusError: true,
      headers: headers,
    );

    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
      ),
    );
    dio.interceptors.add(DioInterceptor(dio, getIt.get()));

    return dio;
  }
}

class DioInterceptor extends Interceptor {
  final Dio dio;
  final NetworkInfo networkInfo;

  DioInterceptor(this.dio, this.networkInfo);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    bool isOnline = await networkInfo.isConnected;

    if (!isOnline) {
      final context = navigatorKey.currentContext;
      hideLoading();
      ToastManager.showWarningToast(
        "الإتصال",
        context,
        "تعذر الاتصال بالإنترنت",
      );
      return handler.reject(
        DioException(
          requestOptions: options,
          error: "No Internet Connection",
          type: DioExceptionType.unknown,
        ),
      );
    }

    // لو في نت، كمل الطلب عادي
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      // ✅ هنا أي Response ب401 هيطبع "مفيش توكن"
      RedirctToLogin.redirectToLogin(navigatorKey.currentContext!);
    }

    // كمل باقي التعامل مع الخطأ
    return handler.next(err);
  }
}





// const String applicationJson = 'application/json';
// const String contentType = 'content-type';
// const String accept = 'accept';
// const String authorization = 'authorization';
// const String defaultLanguage = 'language';
// final _refreshTokenLock = Lock();

// class DioFactory {
//   final AppPreferences _appPreferences;
//   DioFactory(this._appPreferences);

//   Future<Dio> getDio({bool? isScanningTime, bool withToken = true}) async {
//     Dio dio = Dio();

//     // String language=await _appPreferences.getAppLanguage();
//     Map<String, String> headers = {
//       contentType: applicationJson,
//       accept: applicationJson,
//       authorization: 'Bearer ${CacheHelper.getData(key: CacheKeys.userToken)}',
//     };

//     dio.options = BaseOptions(
//       baseUrl: EndPoints.baseUrl,
//       //    baseUrl: "https://educationapi.mygatein.com/",

//       connectTimeout:
//           isScanningTime == true ? const Duration(seconds: 15) : null,

//       receiveDataWhenStatusError: true,
//       headers: headers,
//     );
//     dio.interceptors.add(PrettyDioLogger(
//         requestHeader: true, requestBody: true, responseHeader: true));

//     dio.interceptors.add(DioInterceptor(dio, getIt.get()));
//     return dio;
//   }
// }

// class DioInterceptor extends Interceptor {
//   final Dio dio;
//   final NetworkInfo networkInfo;

//   DioInterceptor(this.dio, this.networkInfo);

//   @override
//   void onRequest(
//       RequestOptions options, RequestInterceptorHandler handler) async {
//     bool isOnline = await networkInfo.isConnected;

//     if (!isOnline) {
//       final context = navigatorKey.currentContext;
//       hideLoading();
//       ToastManager.showWarningToast(
//           "الإتصال", context, "تعذر الاتصال بالإنترنت");

//       return handler.reject(
//         DioException(
//           requestOptions: options,
//           error: "No Internet Connection",
//           type: DioExceptionType.unknown,
//         ),
//       );
//     }

//     // لو في نت، كمل الطلب عادي
//     return handler.next(options);
//   }

//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) async {
//     if (err.response?.statusCode == 401) {
//       if (kDebugMode) print("🔄 Token Expired, Refreshing...");

//       bool refreshed = await refreshAccessToken();

//       if (refreshed) {
//         final options = err.requestOptions;
//         final newToken = CacheHelper.getData(key: CacheKeys.userToken);
//         options.headers[authorization] = 'Bearer $newToken';

//         try {
//           final Response response = await dio.fetch(options);
//           return handler.resolve(response);
//         } catch (e) {
//           return handler.reject(err);
//         }
//       } else {}
//     }

//     return handler.reject(err);
//   }
// }

// Future<bool> refreshAccessToken() async {
//   return _refreshTokenLock.synchronized(() async {
//     final refreshToken = CacheHelper.getData(key: CacheKeys.refreshToken);

//     if (refreshToken == null) return false;

//     try {
//       final response = await http.post(
//         //Uri.parse("https://educationapi.mygatein.com/Users/Refresh"),
//         Uri.parse(CacheHelper.getData(key: CacheKeys.baseUrl) +
//             EndPoints.refreshToken),
//         headers: {
//           "Content-Type": "application/json",
//           "Accept": "application/json",
//         },
//         body: jsonEncode({
//           "refreshToken": refreshToken,
//         }),
//       );

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data["accessToken"] != null && data["refreshToken"] != null) {
//           await CacheHelper.saveData(
//               key: CacheKeys.userToken, value: data["accessToken"]);
//           await CacheHelper.saveData(
//               key: CacheKeys.refreshToken, value: data["refreshToken"]);

//           if (kDebugMode) print("✅ Token refreshed successfully (http)");
//           return true;
//         }
//       } else if (response.statusCode == 401) {
//         // refresh token انتهى
//         if (kDebugMode) {
//           print("❌ Refresh token expired (http)");
//           print("Response body: ${response.body}"); // ✅ يوضح السبب الحقيقي
//         }
//         RedirctToLogin.redirectToLogin(navigatorKey.currentContext!);
//         return false;
//       } else {
//         if (kDebugMode) {
//           print("❌ Unexpected status code: ${response.statusCode}");
//           print("Response body: ${response.body}");
//         }
//       }
//     } catch (e) {
//       if (kDebugMode) print("❌ Failed to refresh token (http): $e");
//     }
//     return false;
//   });
// }

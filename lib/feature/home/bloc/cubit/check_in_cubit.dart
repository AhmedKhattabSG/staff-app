import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:staff_attendance/core/utils/easy_loading.dart';
import 'package:staff_attendance/core/utils/flutter_toast.dart';
import 'package:staff_attendance/feature/home/repo/checkin_repo.dart';
import 'package:geocoding/geocoding.dart';

part 'check_in_state.dart';

class CheckInCubit extends Cubit<CheckInState> {
  final CheckInRepo checkInRepo;

  CheckInCubit({required this.checkInRepo}) : super(CheckInInitial());

  Future<void> checkIn(BuildContext context) async {
    emit(CheckInLoading());
    showLoading();
    try {
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          emit(CheckInError());
          ToastManager.showErrorToast(
            "خطأ",
            context,
            "يجب السماح بالوصول إلى الموقع",
          );
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        emit(CheckInError());
        ToastManager.showErrorToast(
          "خطأ",
          context,
          "الرجاء تفعيل الموقع من الإعدادات",
        );
        hideLoading();
        return;
      }

      // 📍  فحص النطاق
      // final isInsideCollege = await checkAttendance(
      //   schoolLat: 30.054020,
      //   schoolLng: 31.323305,
      //   radiusInMeters: 500,
      // );

      // if (!isInsideCollege) {
      //   emit(CheckInOutOfRange());
      //   ToastManager.showErrorToast(
      //     "خارج النطاق",
      //     context,
      //     " .أنت خارج نطاق الكلية",
      //   );
      //   hideLoading();

      //   return;
      // }

      //  الموقع الحالي
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      String placeName = await getPlaceName(
        position.latitude,
        position.longitude,
      );

      final result = await checkInRepo.checkIn(
        latitude: position.latitude,
        longtude: position.longitude,
        placeName: placeName,
      );

      if (result == null) {
        emit(CheckInError());
        ToastManager.showErrorToast("فشل", context, "حدث خطأ غير متوقع");
        hideLoading();

        return;
      }

      if (result.statusCode == 200) {
        emit(CheckInSuccess());
        ToastManager.showSuccessToast("نجح", context, "تم تسجيل الحضور بنجاح");
        hideLoading();

        return;
      }

      // ❌ فشل 400
      if (result.statusCode == 400) {
        emit(CheckInError());

        final message = result.message ?? "لا يمكن تسجيل الحضور";

        ToastManager.showErrorToast(
          "فشل",
          context,
          message == "Attendance already recorded today"
              ? "تم تسجيل الحضور بالفعل اليوم"
              : "موقعك الحالي خارج النطاق",
        );
        hideLoading();

        return;
      }

      emit(CheckInError());
      ToastManager.showErrorToast("خطأ", context, "حدث خطأ، حاول مرة أخرى");
      hideLoading();
    } catch (e) {
      if (kDebugMode) print('Check-in failed: $e');
      emit(CheckInError());
      ToastManager.showErrorToast("فشل", context, " . فشل تسجيل الحضور");
      hideLoading();
    }
  }

  Future<void> checkOut({required BuildContext context}) async {
    emit(CheckOutLoading());
    showLoading();
    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      String placeName = await getPlaceName(
        position.latitude,
        position.longitude,
      );
      final result = await checkInRepo.checkOut(
        latitude: position.latitude,
        longtude: position.longitude,
        placeName: placeName,
      );

      if (result == null) {
        ToastManager.showErrorToast("فشل", context, "حدث خطأ غير متوقع");
        emit(CheckOutFinished());
        hideLoading();
        return;
      }

      ///  SUCCESS
      if (result.statusCode == 200) {
        ToastManager.showSuccessToast(
          "تم بنجاح",
          context,
          result.message ?? "تم تسجيل الانصراف",
        );
        hideLoading();
      } else {
        final message = result.message ?? "";

        ToastManager.showErrorToast("فشل", context, message);
        hideLoading();
      }

      emit(CheckOutFinished());
      hideLoading();
    } catch (e) {
      emit(CheckOutFinished());
      hideLoading();
    }
  }

  Future<bool> checkAttendance({
    required double schoolLat,
    required double schoolLng,
    double radiusInMeters = 500,
    int durationSeconds = 15,
    int intervalSeconds = 5,
    double maxAccuracy = 30,
  }) async {
    int requiredReads = durationSeconds ~/ intervalSeconds;

    for (int i = 0; i < requiredReads; i++) {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      if (position.accuracy > maxAccuracy) {
        return false;
      }

      double distance = Geolocator.distanceBetween(
        schoolLat,
        schoolLng,
        position.latitude,
        position.longitude,
      );

      if (distance > radiusInMeters) {
        return false;
      }

      if (i < requiredReads - 1) {
        await Future.delayed(Duration(seconds: intervalSeconds));
      }
    }

    return true;
  }

  Future<String> getPlaceName(double lat, double lng) async {
    try {
      print("📍 Start Geocoding for: lat=$lat , lng=$lng");

      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;

        final placeName = [
          place.name,
          place.street,
          place.subLocality,
          place.locality,
        ].where((e) => e != null && e.isNotEmpty).join(' - ');

        return placeName;
      }

      print(" No placemarks found");
      return "موقع غير معروف";
    } catch (e) {
      //  طباعة الخطأ لو حصل فشل
      print(" Geocoding Error: $e");
      return "فشل تحديد الموقع";
    }
  }
}

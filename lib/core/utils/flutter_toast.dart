// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:staff_attendance/core/text/app_text.dart';
//  import 'package:toastification/toastification.dart';

// import '../theming/assets.dart';
// import '../theming/colors.dart';
 
// class ToastManager{
//   static void showInfoToast(String message,context,String description) {
//     toastification.show(
//       context: context,
//       type: ToastificationType.info,
//       style: ToastificationStyle.flatColored,
//       autoCloseDuration: const Duration(seconds: 3),
//       title: Text16(
//         text: message,
//         textColor: Colors.white,
//         weight: FontWeight.w700,
//       ),
//       description: Text14(
//         text: description,
//         textColor: Colors.white.withOpacity(0.8),
//         weight: FontWeight.w600,
//       ),
//       icon: SvgPicture.asset(Assets.infoIcon,color: Colors.white,),
//       alignment: Alignment.topCenter,
//       direction: TextDirection.rtl,
//       animationDuration: const Duration(milliseconds: 500),
//       primaryColor: AppColors.primaryColor,
//       backgroundColor: const Color(0xFF4FB1ED),
//       foregroundColor: Colors.white,
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
//       margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
//       borderRadius: BorderRadius.circular(8),
//       showProgressBar: false,
//       closeButtonShowType: CloseButtonShowType.always,
//       closeOnClick: true,
//       pauseOnHover: true,
//       dragToClose: true,
//       applyBlurEffect: false,
//       callbacks: ToastificationCallbacks(
//         onTap: (toastItem) => print('Toast ${toastItem.id} tapped'),
//         onCloseButtonTap: (toastItem) =>
//             print('Toast ${toastItem.id} close button tapped'),
//         onAutoCompleteCompleted: (toastItem) =>
//             print('Toast ${toastItem.id} auto complete completed'),
//         onDismissed: (toastItem) =>
//             print('Toast ${toastItem.id} dismissed'),
//       ),
//     );
//   }
//   static void showWarningToast(String message,context,String description) {
//     toastification.show(
//       context: context,
//       type: ToastificationType.warning,
//       style: ToastificationStyle.flatColored,
//       autoCloseDuration: const Duration(seconds: 3),
//       title: Text16(
//         text: message,
//         textColor: Colors.black,
//         weight: FontWeight.w600,
//       ),
//       description: Text14(
//         text: description,
//         textColor: Colors.black,
//         weight: FontWeight.w500,
//       ),
//       icon: SvgPicture.asset(Assets.warningIcon,color: Colors.black),
//       alignment: Alignment.topCenter,
//       direction: TextDirection.rtl,
//       animationDuration: const Duration(milliseconds: 500),
//       primaryColor: const Color(0xFFC99C00),
//       backgroundColor:const Color(0xffffe78a),
//       foregroundColor: Colors.black,
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
//       margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
//       borderRadius: BorderRadius.circular(8),
//       showProgressBar: false,
//       closeButtonShowType: CloseButtonShowType.always,
//       closeOnClick: true,
//       pauseOnHover: true,
//       dragToClose: true,
//       applyBlurEffect: false,
//       callbacks: ToastificationCallbacks(
//         onTap: (toastItem) => print('Toast ${toastItem.id} tapped'),
//         onCloseButtonTap: (toastItem) =>
//             print('Toast ${toastItem.id} close button tapped'),
//         onAutoCompleteCompleted: (toastItem) =>
//             print('Toast ${toastItem.id} auto complete completed'),
//         onDismissed: (toastItem) =>
//             print('Toast ${toastItem.id} dismissed'),
//       ),
//     );
//   }
//   static void showSuccessToast(String message,context,String description) {
//     toastification.show(
//       context: context,
//       type: ToastificationType.success,
//       style: ToastificationStyle.flatColored,
//       autoCloseDuration: const Duration(seconds: 3),
//       title: Text16(
//         text: message,
//         textColor: Colors.white,
//         weight: FontWeight.w600,
//       ),
//       description: Text14(
//         text: description,
//         textColor: Colors.white,
//         weight: FontWeight.w500,
//       ),
//       icon: SvgPicture.asset(Assets.checkIcon,color: Colors.white),
//       alignment: Alignment.topCenter,
//       direction: TextDirection.rtl,
//       animationDuration: const Duration(milliseconds: 500),
//       primaryColor: AppColors.primaryColor,
//       backgroundColor: AppColors.greenTextColor,
//       foregroundColor: Colors.white,
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
//       margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
//       borderRadius: BorderRadius.circular(8),
//       showProgressBar: false,
//       closeButtonShowType: CloseButtonShowType.always,
//       closeOnClick: true,
//       pauseOnHover: true,
//       dragToClose: true,
//       applyBlurEffect: false,
//       callbacks: ToastificationCallbacks(
//         onTap: (toastItem) => print('Toast ${toastItem.id} tapped'),
//         onCloseButtonTap: (toastItem) =>
//             print('Toast ${toastItem.id} close button tapped'),
//         onAutoCompleteCompleted: (toastItem) =>
//             print('Toast ${toastItem.id} auto complete completed'),
//         onDismissed: (toastItem) =>
//             print('Toast ${toastItem.id} dismissed'),
//       ),
//     );
//   }
//   static void showErrorToast(String message,context,String description) {
//     toastification.show(
//       context: context,
//       type: ToastificationType.success,
//       style: ToastificationStyle.flatColored,
//       autoCloseDuration: const Duration(seconds: 3),
//       title: Text16(
//         text: message,
//         textColor: Colors.black,
//         weight: FontWeight.w600,
//       ),
//       description: Text14(
//         text: description,
//         textColor: Colors.black,
//         weight: FontWeight.w500,
//       ),
//       icon: SvgPicture.asset(Assets.removeIcon,color: Colors.black,width: 24,),
//       alignment: Alignment.topCenter,
//       direction: TextDirection.rtl,
//       animationDuration: const Duration(milliseconds: 500),
//       primaryColor: Colors.red,
//       backgroundColor:const Color(0xFFFFA1A1),
//       foregroundColor: Colors.black,
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
//       margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
//       borderRadius: BorderRadius.circular(8),
//       showProgressBar: false,
//       closeButtonShowType: CloseButtonShowType.always,
//       closeOnClick: true,
//       pauseOnHover: true,
//       dragToClose: true,
//       applyBlurEffect: false,
//       callbacks: ToastificationCallbacks(
//         onTap: (toastItem) => print('Toast ${toastItem.id} tapped'),
//         onCloseButtonTap: (toastItem) =>
//             print('Toast ${toastItem.id} close button tapped'),
//         onAutoCompleteCompleted: (toastItem) =>
//             print('Toast ${toastItem.id} auto complete completed'),
//         onDismissed: (toastItem) =>
//             print('Toast ${toastItem.id} dismissed'),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:staff_attendance/core/theming/assets.dart';
import 'package:toastification/toastification.dart';

import '../theming/colors.dart';
import '../widgets/custom_texts.dart';

class ToastManager {
  static void showInfoToast(String message, context, String description) {
    toastification.show(
      context: context,
      type: ToastificationType.info,
      // style: ToastificationStyle.flatColored,
      autoCloseDuration: const Duration(seconds: 3),
      title: Text16(
        text: message,
        textColor: Colors.white,
        weight: FontWeight.w700,
      ),
      description: Text14(
        text: description,
        textColor: Colors.white.withOpacity(0.8),
        weight: FontWeight.w600,
      ),
      icon: SvgPicture.asset(
        Assets.infoIcon,
        color: Colors.white,
      ),
      alignment: Alignment.topCenter,
      direction: TextDirection.rtl,
      animationDuration: const Duration(milliseconds: 500),
      primaryColor: AppColors.primaryColor,
      backgroundColor: const Color(0xFF4FB1ED),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      borderRadius: BorderRadius.circular(8),
      showProgressBar: false,
      closeButtonShowType: CloseButtonShowType.always,
      closeOnClick: true,
      pauseOnHover: true,
      dragToClose: true,
      applyBlurEffect: false,
      callbacks: ToastificationCallbacks(
        onTap: (toastItem) => print('Toast ${toastItem.id} tapped'),
        onCloseButtonTap: (toastItem) =>
            print('Toast ${toastItem.id} close button tapped'),
        onAutoCompleteCompleted: (toastItem) =>
            print('Toast ${toastItem.id} auto complete completed'),
        onDismissed: (toastItem) => print('Toast ${toastItem.id} dismissed'),
      ),
    );
  }

  static void showWarningToast(String message, context, String description) {
    toastification.show(
      context: context,
      type: ToastificationType.warning,
      // style: ToastificationStyle.flatColored,
      autoCloseDuration: const Duration(seconds: 3),
      title: Text16(
        text: message,
        textColor: Colors.black,
        weight: FontWeight.w600,
      ),
      description: Text14(
        text: description,
        textColor: Colors.black,
        weight: FontWeight.w500,
      ),
      icon: SvgPicture.asset(Assets.warningIcon, color: Colors.black),
      alignment: Alignment.topCenter,
      direction: TextDirection.rtl,
      animationDuration: const Duration(milliseconds: 500),
      primaryColor: const Color(0xFFC99C00),
      backgroundColor: const Color(0xffffe78a),
      foregroundColor: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      borderRadius: BorderRadius.circular(8),
      showProgressBar: false,
      closeButtonShowType: CloseButtonShowType.always,
      closeOnClick: true,
      pauseOnHover: true,
      dragToClose: true,
      applyBlurEffect: false,
      callbacks: ToastificationCallbacks(
        onTap: (toastItem) => print('Toast ${toastItem.id} tapped'),
        onCloseButtonTap: (toastItem) =>
            print('Toast ${toastItem.id} close button tapped'),
        onAutoCompleteCompleted: (toastItem) =>
            print('Toast ${toastItem.id} auto complete completed'),
        onDismissed: (toastItem) => print('Toast ${toastItem.id} dismissed'),
      ),
    );
  }

  static void showSuccessToast(String message, context, String description) {
    toastification.show(
      context: context,
      type: ToastificationType.success,
      // style: ToastificationStyle.flatColored,
      autoCloseDuration: const Duration(seconds: 3),
      title: Text16(
        text: message,
        textColor: Colors.white,
        weight: FontWeight.w600,
      ),
      description: Text14(
        text: description,
        textColor: Colors.white,
        weight: FontWeight.w500,
      ),
      icon: SvgPicture.asset(Assets.checkIcon, color: Colors.white),
      alignment: Alignment.topCenter,
      direction: TextDirection.rtl,
      animationDuration: const Duration(milliseconds: 500),
      primaryColor: AppColors.primaryColor,
      backgroundColor: AppColors.primaryColor,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      borderRadius: BorderRadius.circular(8),
      showProgressBar: false,
      closeButtonShowType: CloseButtonShowType.always,
      closeOnClick: true,
      pauseOnHover: true,
      dragToClose: true,
      applyBlurEffect: false,
      callbacks: ToastificationCallbacks(
        onTap: (toastItem) => print('Toast ${toastItem.id} tapped'),
        onCloseButtonTap: (toastItem) =>
            print('Toast ${toastItem.id} close button tapped'),
        onAutoCompleteCompleted: (toastItem) =>
            print('Toast ${toastItem.id} auto complete completed'),
        onDismissed: (toastItem) => print('Toast ${toastItem.id} dismissed'),
      ),
    );
  }

  static void showErrorToast(String message, context, String description) {
    toastification.show(
      context: context,
      type: ToastificationType.success,
      // style: ToastificationStyle.flatColored,
      autoCloseDuration: const Duration(seconds: 3),
      title: Text16(
        text: message,
        textColor: Colors.black,
        weight: FontWeight.w600,
      ),
      description: Text14(
        text: description,
        textColor: Colors.black,
        weight: FontWeight.w500,
      ),
      icon: SvgPicture.asset(
        Assets.removeIcon,
        color: Colors.black,
        width: 24,
      ),
      alignment: Alignment.topCenter,
      direction: TextDirection.rtl,
      animationDuration: const Duration(milliseconds: 500),
      primaryColor: Colors.red,
      backgroundColor: const Color(0xFFFFA1A1),
      foregroundColor: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      borderRadius: BorderRadius.circular(8),
      showProgressBar: false,
      closeButtonShowType: CloseButtonShowType.always,
      closeOnClick: true,
      pauseOnHover: true,
      dragToClose: true,
      applyBlurEffect: false,
      callbacks: ToastificationCallbacks(
        onTap: (toastItem) => print('Toast ${toastItem.id} tapped'),
        onCloseButtonTap: (toastItem) =>
            print('Toast ${toastItem.id} close button tapped'),
        onAutoCompleteCompleted: (toastItem) =>
            print('Toast ${toastItem.id} auto complete completed'),
        onDismissed: (toastItem) => print('Toast ${toastItem.id} dismissed'),
      ),
    );
  }
}

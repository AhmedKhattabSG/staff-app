import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
 import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:staff_attendance/core/Internet%20checker/widgets/no_internet_lottie.dart';
import 'package:staff_attendance/core/text/app_text.dart';
import 'package:staff_attendance/core/theming/colors.dart';

 


class InternetConnectionWidget extends StatefulWidget {
  const InternetConnectionWidget({super.key, required this.child});
  final Widget child;

  @override
  State<InternetConnectionWidget> createState() =>
      _InternetConnectionWidgetState();
}

class _InternetConnectionWidgetState extends State<InternetConnectionWidget> {
  late StreamSubscription<InternetConnectionStatus> subscription;
  bool isConnected = true;
  @override
  void initState() {
    print("-----------------------------------From Network----------------------------------");
    super.initState();
    subscription = InternetConnectionChecker()
        .onStatusChange
        .asBroadcastStream()
        .listen((result) {
      if (result == InternetConnectionStatus.disconnected) {
        setState(() {
          isConnected = false;
          print("-----------------------------------From Network Disconnected----------------------------------");
        });
      }
      if (result == InternetConnectionStatus.connected) {
        print("-----------------------------------From Network connected----------------------------------");

        if (isConnected == false) {
          print("-----------------------------------From Network connected after disconnect----------------------------------");

          // HomeCubit.get(context).getMyReservation();
          // HomeCubit.get(context).getPlaygroundTypes();
          // HomeCubit.get(context).getPlaygrounds();
          // ProfileCubit.get(context).getProfileData();
          // context.read<FavoritesBloc>().add(GetFavoritesEvent(
          //     userId: CacheHelper.getData(key: CacheKeys.uId)));


          isConnected = true;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: StreamBuilder<InternetConnectionStatus>(
        stream: InternetConnectionChecker().onStatusChange,
        initialData: InternetConnectionStatus.connected,
        builder: (context, snapshot) {
          final isConnected =
              snapshot.data == InternetConnectionStatus.connected;
          return isConnected
              ? widget.child
              : Container(
                  color: AppColors.black,
                  width: MediaQuery.sizeOf(context).width,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const NotInternetLottie(),
                      Text20(text: "No Internet Connection !".tr()),
                    ],
                  ),
                );
        },
      ),
    );
  }
}
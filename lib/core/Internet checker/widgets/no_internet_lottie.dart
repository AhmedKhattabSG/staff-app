import 'package:flutter/material.dart';
 

class NotInternetLottie extends StatefulWidget {
  const NotInternetLottie({super.key});

  @override
  State<NotInternetLottie> createState() => _NotInternetLottieState();
}

class _NotInternetLottieState extends State<NotInternetLottie>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("No internet connection")
    );
  }
}
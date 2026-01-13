
import 'package:flutter/material.dart';

class DevBanner extends StatelessWidget {
  final Widget child;
  const DevBanner({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        Positioned(
          top: 15,
          left: -20,
          child: Transform.rotate(
            angle: -0.5, // دوران شريط التطوير
            child: Container(
               
              padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 8),
              color: Colors.red.withOpacity(0.7),
              child: const Text(
                "قيد التطوير",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
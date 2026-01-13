import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ImageShimmer extends StatelessWidget {
  final double width;
  final double height;
  final color;
  const ImageShimmer(
      {super.key, required this.width, required this.height, this.color});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      enabled: true,
      baseColor: Colors.white,
      highlightColor: const Color.fromARGB(255, 204, 204, 204).withOpacity(0.5),
      direction: ShimmerDirection.ltr,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.r),
            color: color ?? Colors.grey.withOpacity(0.5)),
        height: height,
        width: width,
      ),
    );
  }
}

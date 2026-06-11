import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';

class SuccessIcon extends StatelessWidget {
  const SuccessIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220.w,
      height: 220.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          //Scattered dots
          Positioned(
            top: 10.h,
            left: 20.w,
            child: _Dot(size: 20, opacity: 0.5),
          ),
          Positioned(
            top: 20.h,
            right: 30.w,
            child: _Dot(size: 8, opacity: 0.4),
          ),
          Positioned(
            bottom: 30.h,
            left: 15.w,
            child: _Dot(size: 12, opacity: 0.35),
          ),
          Positioned(
            bottom: 20.h,
            right: 20.w,
            child: _Dot(size: 12, opacity: 0.4),
          ),
          Positioned(top: 80.h, left: 5.w, child: _Dot(size: 5, opacity: 0.3)),
          Positioned(top: 80.h, right: 5.w, child: _Dot(size: 5, opacity: 0.3)),

          //Big pink circle
          Container(
            width: 185.w,
            height: 185.h,
            decoration: BoxDecoration(
              color: AppColors.dotActive.withOpacity(0.59),
              shape: BoxShape.circle,
            ),
          ),

          //Rounded checkmark box
          Container(
            width: 68.6.w,
            height: 68.6.h,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(18.r),
              border: Border.all(color: Colors.white, width: 3.8),
            ),
            child: Center(
              child: Icon(Icons.check, color: Colors.white, size: 40.sp),
            ),
          ),
        ],
      ),
    );
  }
}

//Dot helper
class _Dot extends StatelessWidget {
  final double size;
  final double opacity;

  const _Dot({required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.w,
      height: size.h,
      decoration: BoxDecoration(
        color: AppColors.dotActive.withOpacity(1),
        shape: BoxShape.circle,
      ),
    );
  }
}

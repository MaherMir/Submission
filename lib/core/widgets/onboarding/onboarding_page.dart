import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/onboarding/onboarding_page_model.dart';
import 'package:princess_beauty/core/utils/app_fonts.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingPageModel page;
  final Map<String, double> iconStats;

  const OnboardingPage({
    super.key,
    required this.page,
    required this.iconStats,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: iconStats['top']!.h,
          left: iconStats['left']!.w,
          width: iconStats['width']!.w,
          height: iconStats['height']!.h,
          child: Image.asset(
            page.iconPath,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.star_outline,
              size: 100,
              color: Colors.white24,
            ),
          ),
        ),

        //Title
        Positioned(
          bottom: 265.h,
          left: 32.w,
          right: 32.w,
          child: Text(
            page.title,
            textAlign: TextAlign.center,
            style: AppFonts.extraLight(
              fontSize: 34.sp,
              height: 1.4,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ],
    );
  }
}

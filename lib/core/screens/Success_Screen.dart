import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/routes/app_router.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';
import 'package:princess_beauty/core/utils/app_fonts.dart';
import 'package:princess_beauty/core/widgets/auth/success_icon.dart';
import 'package:princess_beauty/core/widgets/onboarding/glass_button.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackground,
      body: Stack(
        children: [
          //Background
          Positioned.fill(
            child: Image.asset(
              'assets/images/full_blured_bg.png',
              fit: BoxFit.cover,
            ),
          ),

          //Gradient overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.gradientDarkStrong.withOpacity(0.77),
                    AppColors.gradientLightStrong.withOpacity(0.77),
                  ],
                  stops: const [0.0, 1.0],
                ),
              ),
            ),
          ),

          //Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  const Spacer(flex: 2),

                  const SuccessIcon(),
                  SizedBox(height: 80.h),

                  //Successful Text
                  Text(
                    'Successful !',
                    style: AppFonts.extraLight(fontSize: 32.sp),
                  ),

                  SizedBox(height: 30.h),

                  //Subtitle
                  Text(
                    'Your account is ready to use. You will be\nredirected to the Home page in a few\nseconds..',
                    textAlign: TextAlign.center,
                    style: AppFonts.light(
                      fontSize: 16.sp,
                      color: Colors.white.withOpacity(0.7),
                      height: 1.6,
                    ),
                  ),

                  const Spacer(flex: 3),

                  //Continue button
                  GlassButton(
                    label: 'Continue',
                    fontSize: 24.sp,
                    onTap: () => Navigator.pushReplacementNamed(
                      context,
                      AppRoutes.signin,
                    ),
                  ),

                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

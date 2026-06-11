import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/routes/app_router.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';
import 'package:princess_beauty/core/utils/app_fonts.dart';
import 'package:princess_beauty/core/widgets/login/social_button.dart';
import 'package:princess_beauty/core/widgets/onboarding/glass_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background photo
          Positioned(
            top: 0,
            left: -(440.w - 1.sw) / 2,
            width: 440.w,
            height: 956.h,
            child: Image.asset(
              'assets/images/half_blured_bg.png',
              fit: BoxFit.cover,
              opacity: const AlwaysStoppedAnimation(1.0),
            ),
          ),

          //gradient overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppColors.gradientDark.withOpacity(0.30),
                    AppColors.gradientDark.withOpacity(0.94),
                  ],
                  stops: const [0.25, 0.55, 1.0],
                ),
              ),
            ),
          ),

          // Content
          Positioned(
            bottom: 0,
            left: 25.w,
            right: 25.w,
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //Step Inside text
                  Text(
                    'Step Inside',
                    style: AppFonts.extraLight(fontSize: 36.sp, height: 1.6),
                  ),

                  SizedBox(height: 8.h),

                  // Princess name image
                  Opacity(
                    opacity: 0.46,
                    child: Image.asset(
                      'assets/images/princess_name.png',
                      width: 163.w,
                      height: 50.h,
                      fit: BoxFit.contain,
                    ),
                  ),

                  SizedBox(height: 32.h),

                  //Continue with Google
                  SocialButton(
                    label: 'Continue with Google',
                    iconAsset: 'assets/images/google_icon.png',
                    onTap: () {},
                  ),

                  SizedBox(height: 18.h),

                  //Continue with Apple
                  SocialButton(
                    label: 'Continue with Apple',
                    iconAsset: 'assets/images/apple_icon.png',
                    onTap: () {},
                  ),

                  SizedBox(height: 20.h),

                  //Or divider
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: Colors.white.withOpacity(0.63),
                          thickness: 1.9,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: Text(
                          'or',
                          style: AppFonts.light(
                            fontSize: 18.sp,
                            color: Colors.white.withOpacity(0.63),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: Colors.white.withOpacity(0.63),
                          thickness: 1.9,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  //Sign in with password
                  GlassButton(
                    label: 'Sign in with password',
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.register),
                    fontSize: 16.sp,
                  ),

                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

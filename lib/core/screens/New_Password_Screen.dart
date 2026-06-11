import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/routes/app_router.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';
import 'package:princess_beauty/core/utils/app_fonts.dart';
import 'package:princess_beauty/core/widgets/auth/auth_text_field.dart';
import 'package:princess_beauty/core/widgets/onboarding/glass_button.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackground,
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset(
              'assets/images/full_blured_bg.png',
              fit: BoxFit.cover,
            ),
          ),

          // Gradient overlay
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

          // Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),

                  //Back arrow
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Image.asset(
                      'assets/images/arrow_left_icon.png',
                      width: 28.w,
                      height: 28.h,
                    ),
                  ),

                  SizedBox(height: 36.h),

                  //Title
                  Text(
                    'Create New\nPassword',
                    style: AppFonts.extraLight(fontSize: 32.sp, height: 1.3),
                  ),

                  SizedBox(height: 110.h),

                  //Subtitle
                  Text(
                    'Create Your New Password',
                    style: AppFonts.light(
                      fontSize: 16.sp,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),

                  SizedBox(height: 65.h),

                  //New password field
                  AuthTextField(
                    hint: 'New password',
                    fontSize: 16.sp,
                    icon: Image.asset(
                      'assets/images/lock_icon.png',
                      width: 21.w,
                      height: 21.h,
                    ),
                    obscure: true,
                    controller: _newPasswordController,
                  ),

                  SizedBox(height: 16.h),

                  //Confirm password field
                  AuthTextField(
                    hint: 'Confirm new password',
                    fontSize: 16.sp,
                    icon: Image.asset(
                      'assets/images/lock_icon.png',
                      width: 21.w,
                      height: 21.h,
                    ),
                    obscure: true,
                    controller: _confirmPasswordController,
                  ),

                  const Spacer(),

                  //Continue button
                  GlassButton(
                    label: 'Continue',
                    fontSize: 20.sp,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.success),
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

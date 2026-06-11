import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/routes/app_router.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';
import 'package:princess_beauty/core/utils/app_fonts.dart';
import 'package:princess_beauty/core/widgets/forgotpassword/Contact_Option_Card.dart';
import 'package:princess_beauty/core/widgets/onboarding/glass_button.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  String _selected = '';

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

          //  Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),

                  // Back arrow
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
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Forgot Password',
                      style: AppFonts.extraLight(fontSize: 36.sp),
                    ),
                  ),

                  SizedBox(height: 150.h),

                  //Subtitle
                  Text(
                    'Select which contact details should we use to\nreset your password',
                    style: AppFonts.light(
                      fontSize: 16.sp,
                      color: Colors.white.withOpacity(0.6),
                      height: 1.5,
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // SMS
                  ContactOptionCard(
                    selected: _selected == 'sms',
                    iconAsset: 'assets/images/chat_icon.png',
                    label: 'Via SMS :',
                    value: '+1 111 ******99',
                    onTap: () => setState(() => _selected = 'sms'),
                  ),

                  SizedBox(height: 26.h),

                  // Email
                  ContactOptionCard(
                    selected: _selected == 'email',
                    iconAsset: 'assets/images/message_icon.png',
                    label: 'Via Email :',
                    value: 'ray***metoui@domain.com',
                    onTap: () => setState(() => _selected = 'email'),
                  ),

                  const Spacer(),

                  // Continue button
                  GlassButton(
                    label: 'Continue',
                    fontSize: 24.sp,
                    onTap: () {
                      if (_selected.isEmpty) return;
                      Navigator.pushNamed(context, AppRoutes.otpVerification);
                    },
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

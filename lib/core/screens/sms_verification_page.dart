import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/routes/app_router.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';
import 'package:princess_beauty/core/utils/app_fonts.dart';
import 'package:princess_beauty/core/widgets/forgotpassword/otp_boxes_row.dart';
import 'package:princess_beauty/core/widgets/onboarding/glass_button.dart';
import 'dart:async';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _controllers = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  int _secondsLeft = 53;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft == 0) {
        t.cancel();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  void _resendCode() {
    if (_secondsLeft > 0) return;
    setState(() => _secondsLeft = 53);
    _startTimer();
  }

  @override
  void dispose() {
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    _timer?.cancel();
    super.dispose();
  }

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
                    'Forgot Password',
                    style: AppFonts.extraLight(fontSize: 36.sp),
                  ),

                  SizedBox(height: 150.h),

                  //Subtitle
                  Text(
                    'Select which contact details should we use to\nreset your password',
                    style: AppFonts.light(
                      fontSize: 16.sp,
                      color: Colors.white.withOpacity(0.8),
                      height: 1.5,
                    ),
                  ),

                  SizedBox(height: 50.h),

                  // OTP boxes
                  OtpBoxesRow(
                    controllers: _controllers,
                    focusNodes: _focusNodes,
                    onChanged: (_) {},
                    boxWidth: 87.w,
                    boxHeight: 87.h,
                    gap: 8.w,
                  ),

                  SizedBox(height: 80.h),

                  //Resend code
                  Center(
                    child: GestureDetector(
                      onTap: _resendCode,
                      child: RichText(
                        text: TextSpan(
                          style: AppFonts.regular(
                            fontSize: 14.sp,
                            color: Colors.white.withOpacity(1),
                          ),
                          children: [
                            const TextSpan(text: 'Resend Code in  '),
                            TextSpan(
                              text: '${_secondsLeft}s',
                              style: AppFonts.light(
                                fontSize: 14.sp,
                                color: _secondsLeft > 0
                                    ? AppColors.accentPink
                                    : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  //Confirm button
                  GlassButton(
                    label: 'Confirm',
                    fontSize: 24.sp,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.newPassword),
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

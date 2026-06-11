import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/routes/app_router.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';
import 'package:princess_beauty/core/utils/app_fonts.dart';
import 'package:princess_beauty/core/widgets/auth/auth_text_field.dart';
import 'package:princess_beauty/core/widgets/auth/auth_social_row.dart';
import 'package:princess_beauty/core/widgets/onboarding/glass_button.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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

          //Scrollable content
          SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom,
              ),
              child: SingleChildScrollView(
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

                    SizedBox(height: 24.h),

                    //Title
                    Text(
                      'Login to your\nAccount',
                      style: AppFonts.extraLight(fontSize: 33.sp, height: 1.6),
                    ),

                    SizedBox(height: 32.h),

                    //Email field
                    AuthTextField(
                      hint: 'Email Address',
                      icon: Image.asset(
                        'assets/images/email_icon.png',
                        width: 21.w,
                        height: 21.h,
                      ),
                      controller: _emailController,
                    ),

                    SizedBox(height: 30.h),

                    //Password field
                    AuthTextField(
                      hint: 'Password',
                      icon: Image.asset(
                        'assets/images/lock_icon.png',
                        width: 21.w,
                        height: 21.h,
                      ),
                      obscure: true,
                      controller: _passwordController,
                    ),

                    SizedBox(height: 16.h),

                    //Remember me
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //Remember me
                        GestureDetector(
                          onTap: () =>
                              setState(() => _rememberMe = !_rememberMe),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: Row(
                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  width: 18.w,
                                  height: 18.h,
                                  decoration: BoxDecoration(
                                    color: _rememberMe
                                        ? AppColors.accentPink
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(6.r),
                                    border: Border.all(
                                      color: _rememberMe
                                          ? AppColors.accentPink
                                          : Colors.white.withOpacity(0.45),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: _rememberMe
                                      ? Icon(
                                          Icons.check,
                                          size: 12.sp,
                                          color: Colors.white,
                                        )
                                      : null,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  'Remember me',
                                  style: AppFonts.light(
                                    fontSize: 13.sp,
                                    color: Colors.white.withOpacity(0.7),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        //Forgot password
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.forgotPassword,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(right: 12.0),
                            child: Text(
                              'Forgot Password?',
                              style: AppFonts.light(
                                fontSize: 13.sp,
                                color: AppColors.accentPink,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 45.h),

                    //Sign up button
                    GlassButton(
                      label: 'Login',
                      fontSize: 24.sp,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.home);
                      },
                    ),

                    SizedBox(height: 130.h),

                    //Or continue with
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: Colors.white.withOpacity(0.95),
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          child: Text(
                            'or continue with',
                            style: AppFonts.light(
                              fontSize: 18.sp,
                              color: Colors.white.withOpacity(0.78),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: Colors.white.withOpacity(0.95),
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 24.h),

                    //Social buttons row
                    const AuthSocialRow(),

                    SizedBox(height: 32.h),

                    //Already have account
                    Center(
                      child: RichText(
                        text: TextSpan(
                          style: AppFonts.figtree(
                            fontSize: 14.sp,
                            color: Colors.white,
                          ),
                          children: [
                            const TextSpan(text: 'Already have an account? '),
                            WidgetSpan(
                              child: GestureDetector(
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  AppRoutes.register,
                                ),
                                child: Text(
                                  'Sign up',
                                  style: AppFonts.figtree(
                                    fontSize: 14.sp,
                                    color: AppColors.accentPink,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:princess_beauty/core/screens/Forgot_Password_Screen.dart';
import 'package:princess_beauty/core/screens/New_Password_Screen.dart';
import 'package:princess_beauty/core/screens/Success_Screen.dart';
import 'package:princess_beauty/core/screens/login_screen.dart';
import 'package:princess_beauty/core/screens/onboarding_screen.dart';
import 'package:princess_beauty/core/screens/profile_setup_screen.dart';
import 'package:princess_beauty/core/screens/register_screen.dart';
import 'package:princess_beauty/core/screens/signin_screen.dart';
import 'package:princess_beauty/core/screens/sms_verification_page.dart';
import 'package:princess_beauty/core/screens/splash_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String profileSetup = '/profile-setup';
  static const String signin = '/signin';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp-verification';
  static const String newPassword = '/new-password';
  static const String success = '/success';

  static const String home = '/home';

  static Map<String, WidgetBuilder> get routes => {
    splash: (_) => const SplashScreen(),
    onboarding: (_) => const OnboardingScreen(),
    login: (_) => const LoginScreen(),
    register: (_) => const RegisterScreen(),
    profileSetup: (_) => const ProfileSetupScreen(),
    signin: (_) => const SigninScreen(),
    forgotPassword: (_) => const ForgotPasswordScreen(),
    otpVerification: (_) => const OtpVerificationScreen(),
    newPassword: (_) => const NewPasswordScreen(),
    success: (_) => const SuccessScreen(),
  };
}

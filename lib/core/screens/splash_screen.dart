import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/routes/app_router.dart';
import 'package:princess_beauty/core/widgets/splash/splash_loader.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _loaderController;

  @override
  void initState() {
    super.initState();

    _loaderController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 4));
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
  }

  @override
  void dispose() {
    _loaderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          //Background image
          Positioned(
            width: 440.w,
            height: 956.h,
            child: Image.asset(
              'assets/images/half_blured_bg.png',
              fit: BoxFit.cover,
              opacity: const AlwaysStoppedAnimation(1.0),
            ),
          ),

          //Logo
          Positioned(
            top: 553.h,
            left: 182.w,
            width: 75.w,
            height: 109.h,
            child: Opacity(
              opacity: 0.13,
              child: Image.asset(
                'assets/images/princess_logo.png',
                fit: BoxFit.contain,
              ),
            ),
          ),

          // Under logo  Princess name
          Positioned(
            top: 686.h,
            left: 138.w,
            width: 163.w,
            height: 50.h,
            child: Opacity(
              opacity: 0.08,
              child: Image.asset(
                'assets/images/princess_name.png',
                fit: BoxFit.contain,
              ),
            ),
          ),

          //Glass loader
          Positioned(
            top: 803.h,
            left: 182.w,
            width: 76.w,
            height: 76.h,
            child: SplashLoader(controller: _loaderController),
          ),
        ],
      ),
    );
  }
}

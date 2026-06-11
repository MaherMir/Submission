import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/onboarding/onboarding_page_model.dart';
import 'package:princess_beauty/core/routes/app_router.dart';
import 'package:princess_beauty/core/widgets/onboarding/full_blur_background.dart';
import 'package:princess_beauty/core/widgets/onboarding/glass_button.dart';
import 'package:princess_beauty/core/widgets/onboarding/onboarding_page.dart';
import 'package:princess_beauty/core/widgets/onboarding/page_indicator.dart';

const List<OnboardingPageModel> _kPages = [
  OnboardingPageModel(
    iconPath: 'assets/images/onboarding_icon1.png',
    title: 'Tailored Services\nJust For You.',
  ),
  OnboardingPageModel(
    iconPath: 'assets/images/onboarding_icon2.png',
    title: 'Book With Ease,\nAnytime',
  ),
  OnboardingPageModel(
    iconPath: 'assets/images/onboarding_icon3.png',
    title: 'Top-Rated Experts,\nPremium Care.',
  ),
];

const List<Map<String, double>> _kIconStats = [
  {'width': 268, 'height': 268, 'top': 219, 'left': 86},
  {'width': 385, 'height': 375, 'top': 156, 'left': 11},
  {'width': 360, 'height': 360, 'top': 171, 'left': 42},
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < _kPages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Blurred background
          OnboardingBackground(),
          // Logo
          Positioned(
            top: 108.h,
            left: 197.w,
            width: 47.w,
            height: 69.h,
            child: Opacity(
              opacity: 0.13,
              child: Image.asset(
                'assets/images/princess_logo.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          //PageView
          PageView.builder(
            controller: _controller,
            itemCount: _kPages.length,
            physics: const BouncingScrollPhysics(),
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (_, i) =>
                OnboardingPage(page: _kPages[i], iconStats: _kIconStats[i]),
          ),
          //Page indicator
          Positioned(
            top: 730.h,
            left: 0,
            right: 0,
            child: Center(
              child: PageIndicator(
                count: _kPages.length,
                current: _currentPage,
              ),
            ),
          ),
          //Glass button
          Positioned(
            bottom: 65.h,
            left: 25.w,
            right: 25.w,
            child: GlassButton(
              label: _currentPage == _kPages.length - 1
                  ? 'Get Started'
                  : 'Next',
              onTap: _onNext,
            ),
          ),
        ],
      ),
    );
  }
}

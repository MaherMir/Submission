import 'package:flutter/material.dart';
import 'package:princess_beauty/core/onboarding/onboarding_page_model.dart';
import 'package:princess_beauty/core/utils/app_text_styles.dart';

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingPageModel page;

  const OnboardingPageWidget({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 60),

        //logo icon
        Opacity(
          opacity: 0.5,
          child: Image.asset('assets/images/princess_logo.png', height: 45),
        ),

        const Spacer(flex: 3),

        //Icon
        Image.asset(page.iconPath, height: 230, fit: BoxFit.contain),

        const Spacer(flex: 2),

        //Onboarding Title
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            page.title,
            style: AppTextStyles.onboardingTitle,
            textAlign: TextAlign.center,
          ),
        ),

        const Spacer(flex: 6),
      ],
    );
  }
}

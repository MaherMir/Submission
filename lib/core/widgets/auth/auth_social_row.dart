import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';

class AuthSocialRow extends StatelessWidget {
  const AuthSocialRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _SocialIconButton(
          iconAsset: 'assets/images/white_facebook_icon.png',
          onTap: () {},
        ),
        SizedBox(width: 16.w),
        _SocialIconButton(
          iconAsset: 'assets/images/white_google_icon.png',
          onTap: () {},
        ),
        SizedBox(width: 16.w),
        _SocialIconButton(
          iconAsset: 'assets/images/white_apple_icon.png',
          onTap: () {},
        ),
      ],
    );
  }
}

class _SocialIconButton extends StatelessWidget {
  final String iconAsset;
  final VoidCallback onTap;

  const _SocialIconButton({required this.iconAsset, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 102.w,
        height: 67.h,
        decoration: BoxDecoration(
          color: AppColors.kButtonColor.withOpacity(0.30),
          borderRadius: BorderRadius.circular(19.r),
          border: Border.all(color: Colors.white.withOpacity(0.22), width: 1),
        ),
        child: Center(
          child: Image.asset(
            iconAsset,
            width: 24.w,
            height: 24.h,
            errorBuilder: (_, __, ___) =>
                Icon(Icons.public, color: Colors.white54, size: 24.sp),
          ),
        ),
      ),
    );
  }
}

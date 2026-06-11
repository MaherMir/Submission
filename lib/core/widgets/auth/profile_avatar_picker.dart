import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';

class ProfileAvatarPicker extends StatelessWidget {
  final VoidCallback onTap;

  const ProfileAvatarPicker({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 158.w,
            height: 158.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.gradientDarkStrong.withOpacity(0.4),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 2,
              ),
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/profile_image.png',
                width: 158.w,
                height: 158.h,
                fit: BoxFit.cover,
                alignment: Alignment(0, -1),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: -4.w,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                width: 35.w,
                height: 35.h,
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: Image.asset(
                  'assets/images/image_edit_icon.png',
                  width: 15.w,
                  height: 15.h,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

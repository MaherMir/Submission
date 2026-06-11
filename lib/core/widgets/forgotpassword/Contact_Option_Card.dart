import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';
import 'package:princess_beauty/core/utils/app_fonts.dart';

class ContactOptionCard extends StatelessWidget {
  final bool selected;
  final String iconAsset;
  final String label;
  final String value;
  final VoidCallback onTap;

  const ContactOptionCard({
    super.key,
    required this.selected,
    required this.iconAsset,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 126.h,
        decoration: BoxDecoration(
          color: AppColors.buttonlight.withOpacity(0.09),
          borderRadius: BorderRadius.circular(13.r),
          border: Border.all(
            color: selected ? Colors.white : Colors.white.withOpacity(0.29),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: 16.w),

            //Icon circle
            Container(
              width: 71.w,
              height: 71.h,
              decoration: BoxDecoration(
                color: AppColors.dotActive.withOpacity(0.75),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.22),
                  width: 1,
                ),
              ),

              child: Center(
                child: Image.asset(
                  iconAsset,
                  width: 32.w,
                  height: 32.h,
                  errorBuilder: (_, __, ___) => Icon(
                    label.contains('SMS')
                        ? Icons.sms_outlined
                        : Icons.email_outlined,
                    color: AppColors.accentPink,
                    size: 24.sp,
                  ),
                ),
              ),
            ),

            SizedBox(width: 16.w),

            //Label
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppFonts.extraLight(
                    fontSize: 16.sp,
                    color: Colors.white.withOpacity(0.55),
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  value,
                  style: AppFonts.regular(fontSize: 16.sp, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

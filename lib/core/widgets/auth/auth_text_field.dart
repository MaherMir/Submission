import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';
import 'package:princess_beauty/core/utils/app_fonts.dart';

class AuthTextField extends StatelessWidget {
  final String hint;
  final Widget? icon;
  final bool obscure;
  final double? fontSize;
  final double? height;
  final EdgeInsetsGeometry? contentPadding;
  final TextEditingController? controller;

  const AuthTextField({
    super.key,
    required this.hint,
    this.icon,
    this.obscure = false,
    this.controller,
    this.fontSize,
    this.height,
    this.contentPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 69.h,
      decoration: BoxDecoration(
        color: AppColors.buttonlight.withOpacity(0.08),
        borderRadius: BorderRadius.circular(13.r),
        border: Border.all(color: Colors.white.withOpacity(0.29), width: 1),
      ),
      child: Center(
        child: TextField(
          controller: controller,
          obscureText: obscure,
          style: AppFonts.extraLight(fontSize: fontSize ?? 16.sp),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppFonts.extraLight(
              fontSize: fontSize ?? 14.sp,
              color: Colors.white.withOpacity(0.86),
            ),
            prefixIcon: icon != null
                ? Padding(padding: EdgeInsets.all(16.w), child: icon)
                : null,

            contentPadding:
                contentPadding ??
                EdgeInsets.only(
                  left: icon != null ? 0 : 16.w,
                  top: 16.h,
                  bottom: 16.h,
                ),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}

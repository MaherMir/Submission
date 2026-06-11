import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/app_colors.dart';

class GlassButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double? fontSize;
  const GlassButton({
    super.key,
    required this.label,
    required this.onTap,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 390.w,
      height: 67.h,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.kButtonColor,
          borderRadius: BorderRadius.circular(60.5.r),
          border: Border.all(color: Colors.white.withOpacity(0.15), width: 1.5),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(60.5.r),
            splashColor: Colors.white.withOpacity(0.08),
            child: Center(
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w200,
                  fontSize: fontSize ?? 24.sp,
                  height: 1.0,
                  letterSpacing: 0,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

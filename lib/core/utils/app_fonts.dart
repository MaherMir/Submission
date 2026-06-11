import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppFonts {
  static TextStyle extraLight({
    double? fontSize,
    Color color = Colors.white,
    double height = 1.0,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w200,
      fontSize: fontSize ?? 36.sp,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle figtree({
    double? fontSize,
    Color color = Colors.white,
    double height = 1.0,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.figtree(
      fontWeight: FontWeight.w400,
      fontSize: fontSize ?? 14.sp,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle light({
    double? fontSize,
    Color color = Colors.white,
    double height = 1.0,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w300,
      fontSize: fontSize ?? 16.sp,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle regular({
    double? fontSize,
    Color color = Colors.white,
    double height = 1.0,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w400,
      fontSize: fontSize ?? 16.sp,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}

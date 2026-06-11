import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';
import 'package:princess_beauty/core/utils/app_fonts.dart';

class OtpBoxesRow extends StatelessWidget {
  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;
  final ValueChanged<String> onChanged;
  final double? boxWidth;
  final double? boxHeight;
  final double? gap;

  static const List<String> _demoNumbers = ['8', '9', '7', '0'];

  const OtpBoxesRow({
    super.key,
    required this.controllers,
    required this.focusNodes,
    required this.onChanged,
    this.boxWidth,
    this.boxHeight,
    this.gap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (i) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: (gap ?? 8.w) / 2),
          child: _OtpBox(
            controller: controllers[i]..text = _demoNumbers[i],
            focusNode: focusNodes[i],
            boxWidth: boxWidth ?? 72.w,
            boxHeight: boxHeight ?? 80.h,
            onChanged: (val) {
              onChanged(val);
              if (val.length == 1 && i < 3) {
                focusNodes[i + 1].requestFocus();
              } else if (val.isEmpty && i > 0) {
                focusNodes[i - 1].requestFocus();
              }
            },
          ),
        );
      }),
    );
  }
}

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final double boxWidth;
  final double boxHeight;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.boxWidth,
    required this.boxHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: boxWidth,
      height: boxHeight,
      decoration: BoxDecoration(
        color: AppColors.buttonlight.withOpacity(0.18),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: Colors.white.withOpacity(0.4), width: 1),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        onChanged: onChanged,
        maxLength: 1,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: AppFonts.extraLight(fontSize: 36.sp, color: Colors.white),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.only(top: 22.h),
          border: InputBorder.none,
          counterText: '',
        ),
      ),
    );
  }
}

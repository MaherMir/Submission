import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:princess_beauty/core/routes/app_router.dart';
import 'package:princess_beauty/core/utils/app_colors.dart';
import 'package:princess_beauty/core/utils/app_fonts.dart';
import 'package:princess_beauty/core/widgets/auth/auth_text_field.dart';
import 'package:princess_beauty/core/widgets/auth/profile_avatar_picker.dart';
import 'package:princess_beauty/core/widgets/onboarding/glass_button.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _fullNameController = TextEditingController();
  final _nicknameController = TextEditingController();
  final _dobController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedGender = '';

  @override
  void dispose() {
    _fullNameController.dispose();
    _nicknameController.dispose();
    _dobController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.dark(
            primary: AppColors.accentPink,
            surface: AppColors.gradientDarkStrong,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      _dobController.text =
          '${picked.day.toString().padLeft(2, '0')}/'
          '${picked.month.toString().padLeft(2, '0')}/'
          '${picked.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackground,
      body: Stack(
        children: [
          //Background
          Positioned.fill(
            child: Image.asset(
              'assets/images/full_blured_bg.png',
              fit: BoxFit.cover,
            ),
          ),

          //Gradient overlay 
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.gradientDarkStrong.withOpacity(0.77),
                    AppColors.gradientLightStrong.withOpacity(0.77),
                  ],
                  stops: const [0.0, 1.0],
                ),
              ),
            ),
          ),

          //Content
          SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom,
              ),
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16.h),

                    //Top bar
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Image.asset(
                            'assets/images/arrow_left_icon.png',
                            width: 28.w,
                            height: 28.h,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          'Fill Your Profile',
                          style: AppFonts.light(fontSize: 20.sp),
                        ),
                      ],
                    ),

                    SizedBox(height: 32.h),

                    //Avatar 
                    ProfileAvatarPicker(onTap: () {}),

                    SizedBox(height: 32.h),

                    //Full name
                    AuthTextField(
                      hint: 'Full Name',
                      fontSize: 16.sp,
                      height: 61.h,
                      controller: _fullNameController,
                      contentPadding: EdgeInsets.only(left: 40.w),
                    ),

                    SizedBox(height: 14.h),

                    //Nickname 
                    AuthTextField(
                      hint: 'Nickname',
                      fontSize: 16.sp,
                      height: 61.h,
                      controller: _nicknameController,
                      contentPadding: EdgeInsets.only(left: 40.w),
                    ),

                    SizedBox(height: 14.h),

                    // Date of birth
                    GestureDetector(
                      onTap: _pickDate,
                      child: AbsorbPointer(
                        child: AuthTextField(
                          hint: 'Date of Birth',
                          fontSize: 16.sp,
                          height: 61.h,
                          controller: _dobController,
                          contentPadding: EdgeInsets.only(left: 40.w),
                        ),
                      ),
                    ),

                    SizedBox(height: 14.h),

                    //Email
                    AuthTextField(
                      hint: 'Email',
                      fontSize: 16.sp,
                      height: 61.h,
                      controller: _emailController,
                      contentPadding: EdgeInsets.only(left: 40.w),
                    ),

                    SizedBox(height: 14.h),

                    //Phone
                    _PhoneField(controller: _phoneController),

                    SizedBox(height: 14.h),

                    //Gender
                    _GenderField(
                      selected: _selectedGender,
                      onChanged: (v) => setState(() => _selectedGender = v),
                    ),

                    SizedBox(height: 32.h),

                    //Continue 
                    GlassButton(
                      label: 'Continue',
                      fontSize: 24.sp,
                      onTap: () =>
                          Navigator.pushNamed(context, AppRoutes.signin),
                    ),

                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//Phone field
class _PhoneField extends StatelessWidget {
  final TextEditingController controller;
  const _PhoneField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 61.h,
      decoration: BoxDecoration(
        color: AppColors.buttonlight.withOpacity(0.08),
        borderRadius: BorderRadius.circular(13.r),
        border: Border.all(color: Colors.white.withOpacity(0.29), width: 1),
      ),
      child: Row(
        children: [
          // flag and arrow 
          Padding(
            padding: EdgeInsets.only(left: 40.w, top: 0, bottom: 0),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/qatar_flag.png',
                  width: 24.w,
                  height: 19.h,
                ),
                SizedBox(width: 4.w),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.white.withOpacity(0.86),
                  size: 22.sp,
                ),
              ],
            ),
          ),
          //Phone input
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.phone,
              style: AppFonts.light(fontSize: 16.sp),
              decoration: InputDecoration(
                hintText: 'Phone Number',
                hintStyle: AppFonts.light(
                  fontSize: 16.sp,
                  color: Colors.white.withOpacity(0.86),
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//Gender field
class _GenderField extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;
  const _GenderField({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          backgroundColor: AppColors.gradientDarkStrong,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          builder: (_) => Column(
            mainAxisSize: MainAxisSize.min,
            children: ['Male', 'Female', 'Prefer not to say']
                .map(
                  (g) => ListTile(
                    title: Text(g, style: AppFonts.light(fontSize: 15.sp)),
                    onTap: () {
                      onChanged(g);
                      Navigator.pop(context);
                    },
                  ),
                )
                .toList(),
          ),
        );
      },
      child: Container(
        height: 61.h,
        decoration: BoxDecoration(
          color: AppColors.buttonlight.withOpacity(0.08),
          borderRadius: BorderRadius.circular(13.r),
          border: Border.all(color: Colors.white.withOpacity(0.29), width: 1),
        ),
        padding: EdgeInsets.only(left: 40.w, top: 0, bottom: 0),
        child: Row(
          children: [
            Expanded(
              child: Text(
                selected.isEmpty ? 'Gender' : selected,
                style: AppFonts.light(
                  fontSize: 16.sp,
                  color: selected.isEmpty
                      ? Colors.white.withOpacity(0.86)
                      : Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

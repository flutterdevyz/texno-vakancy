import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:techno_vacancy/src/theme/app_colors.dart';

class ButtonWidget extends StatelessWidget {
  final String buttonName;
  final  void Function() onTap;
  const ButtonWidget({super.key, required this.buttonName,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 1.sw,
        height: 56.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: AppColors.primary,
        ),
        alignment: Alignment.center,
        child: Text(buttonName,style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20.sp,
          color: AppColors.textDark
        ),),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:techno_vacancy/src/model/student_model.dart';

class StudentWidget extends StatelessWidget {
  final StudentModel studentModel;
  final void Function() onTap;
  const StudentWidget({super.key, required this.studentModel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 10.h, top: 20.h, left: 16.w, right: 16.w),
        width: 1.sw,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Color(0xffE2E8F0), width: 2.w),
        ),
        padding: EdgeInsets.all(14.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              studentModel.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
                color: Color(0xff0F172A),
              ),
            ),
            Gap(3.h),
            Text(
              studentModel.group,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.normal,
                color: Color(0xff64748B),
              ),
            ),
            Gap(8.h),
            Row(
              children: [
                Text(
                  "Vakansiyalar soni:",
                  style: TextStyle(fontSize: 11.sp, color: Color(0xff0F172A)),
                ),
                Text(
                  "${studentModel.numberOfVacancies}",
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff3B82F6),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

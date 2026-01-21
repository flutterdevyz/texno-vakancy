import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:techno_vacancy/src/model/student_model.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_icons.dart';

class StudentDetailsScreen extends StatelessWidget {
  final StudentModel studentModel;

  const StudentDetailsScreen({super.key, required this.studentModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          studentModel.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20.sp,
            color: Color(0xff0F172A),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size(1.sw, 30.h),
          child: Container(
            width: 187.w,
            height: 24.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22369600.r),
              color: Color(0xffDBEAFE),
            ),
            alignment: Alignment.center,
            child: Text(
              studentModel.group,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.bold,
                color: Color(0xff1E40AF),
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(AppIcons.tasks),
                Gap(7.w),
                Text(
                  "Vakansiyalar bo‘limi",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    color: Color(0xff0F172A),
                  ),
                ),
              ],
            ),
            Gap(16.h),
            Expanded(
              child: ListView.builder(
                itemBuilder: (ctx, index) {
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 4.r),
                    width: 1.sw,
                    height: 76.h,
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      border: Border.all(
                        color: Color(0xffBFDBFE).withOpacity(0.5),
                        width: 2.w,
                      ),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: ListTile(
                      leading: studentModel.status == "Jarayonda"
                          ? SvgPicture.asset(
                              AppIcons.inProcess,
                              width: 20.w,
                              height: 20.h,
                            )
                          : SvgPicture.asset(
                              AppIcons.done,
                              width: 20.w,
                              height: 20.h,
                            ),
                      title: Text(
                        studentModel.jobName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                          color: Color(0xff0F172A),
                        ),
                      ),
                      trailing: Text(
                        studentModel.status,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp,
                          color: studentModel.status == "Jarayonda"
                              ? Color(0xff2563EB)
                              : Color(0xff009966),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:techno_vacancy/src/model/vacancy_model.dart';
import 'package:techno_vacancy/src/theme/app_icons.dart';
import 'package:techno_vacancy/src/theme/app_theme.dart';

class VacancyWidget extends StatelessWidget {
  final void Function() onTap;
  final VacancyModel vacancyModel;

  const VacancyWidget({
    super.key,
    required this.vacancyModel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 15.h),
        width: 1.sw,
        height: 157.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: themeProvider.themeMode().cardColor,
          border: Border.all(color: Color(0xffBFDBFE), width: 2),
        ),
        padding: EdgeInsets.all(16.sp),
        child: Column(
          children: [
            SizedBox(
              width: 1.sw,
              height: 25.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    vacancyModel.title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (vacancyModel.status == "Olingan")
                    Container(
                      width: 72.w,
                      height: 25.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22369600.r),
                        color: Color(0xffD0FAE5),
                        border: Border.all(color: Color(0xffA4F4CF)),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        vacancyModel.status,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                          color: Color(0xff009966),
                        ),
                      ),
                    ),
                  if (vacancyModel.status == "Qilindi")
                    Container(
                      width: 72.w,
                      height: 25.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22369600.r),
                        color: Color(0xff2563EB).withOpacity(0.6),
                        border: Border.all(
                          color: Color(0xff2563EB).withOpacity(0.2),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        vacancyModel.status,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                          color: Color(0xff2563EB),
                        ),
                      ),
                    ),
                  if (vacancyModel.status == "Qilinmagan")
                    Container(
                      width: 100.w,
                      height: 25.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22369600.r),
                        color: Color(0xffEF4444).withOpacity(0.6),
                        border: Border.all(
                          color: Color(0xffEF4444).withOpacity(0.2),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        vacancyModel.status,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                          color: Color(0xffEF4444),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Gap(8.h),
            Text(
              "Selenium yoki Cypress yordamida avtomatlashtirilgan testlar yozish va CI/CD jarayonlariga integratsiya qilish.",
              style: TextStyle(fontSize: 14.sp, color: Color(0xff64748B)),
            ),
            Gap(18.h),
            Row(
              children: [
                SvgPicture.asset(
                  AppIcons.studentActive,
                  width: 15.w,
                  height: 15.w,
                ),
                Gap(6.w),
                Text(
                  vacancyModel.jobPerson,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.sp,
                    color: Color(0xff64748B),
                  ),
                ),
                Spacer(),
                SvgPicture.asset(
                  AppIcons.personCircle,
                  width: 15.w,
                  height: 15.h,
                ),
                Gap(6.w),
                Text(
                  vacancyModel.jobPersonName,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: Color(0xff64748B),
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

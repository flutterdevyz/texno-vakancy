import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:techno_vacancy/src/model/vacancy_model.dart';
import 'package:techno_vacancy/src/theme/app_colors.dart';
import 'package:techno_vacancy/src/theme/app_icons.dart';
import 'package:techno_vacancy/src/theme/app_theme.dart';
import 'package:techno_vacancy/src/widget/button_widget.dart';

class VacancyDetailScreen extends StatelessWidget {
  final VacancyModel vacancyModel;

  const VacancyDetailScreen({super.key, required this.vacancyModel});

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of(context);
    return Scaffold(
      backgroundColor: themeProvider.themeData().scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: themeProvider.themeData().scaffoldBackgroundColor,
        elevation: 0,
        surfaceTintColor: themeProvider.themeData().scaffoldBackgroundColor,
        title: Text(
          "Vakansiya tafsiloti",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
            color: Color(0xff0F172A),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 25.w), // faqat o‘ngdan masofa
            child: SvgPicture.asset(AppIcons.share, width: 15.w, height: 15.h),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.sp),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16.r),
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32.r),
                  color: themeProvider.themeMode().cardColor,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                        Row(
                          children: [
                            SvgPicture.asset(AppIcons.calendar),
                            Gap(3.w),
                            Text(
                              vacancyModel.time,
                              style: TextStyle(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                                color: themeProvider.themeMode().textColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Gap(15.h),
                    Text(
                      vacancyModel.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24.sp,
                        color: Color(0xff0F172A),
                      ),
                    ),
                    Gap(16.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 32.w,
                          height: 32.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: Color(0xff2563EB).withOpacity(0.5),
                          ),
                          padding: EdgeInsets.all(6.sp),
                          child: SvgPicture.asset(AppIcons.studentActive),
                        ),
                        Gap(8.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "O‘qituvchi",
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.normal,
                                color: Color(0xff64748B),
                              ),
                            ),
                            Text(
                              vacancyModel.jobPersonName,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: Color(0xff0F172A),
                              ),
                            ),
                          ],
                        ),
                        Gap(20.w),
                        Container(
                          width: 32.w,
                          height: 32.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: Color(0xffD0FAE5),
                          ),
                          padding: EdgeInsets.all(6.sp),
                          child: SvgPicture.asset(AppIcons.budget),
                        ),
                        Gap(8.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Budget",
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.normal,
                                color: Color(0xff64748B),
                              ),
                            ),
                            Text(
                              "\$1,200 - \$1,800",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: Color(0xff0F172A),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Gap(16.h),
                    Divider(color: Color(0xffBFDBFE), height: 2.h),
                    Gap(16.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset(AppIcons.tasks),
                        Gap(7.w),
                        Text(
                          "Vazifa tavsifi",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                            color: Color(0xff0F172A),
                          ),
                        ),
                      ],
                    ),
                    Gap(12.h),
                    Text(
                      vacancyModel.description,
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: Color(0xff64748B),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(50.h),
              ButtonWidget(
                buttonName:
                    vacancyModel.status == "Olingan" ||
                        vacancyModel.status == "Qilindi"
                    ? "Olinib bo‘lgan"
                    : "Olish",
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

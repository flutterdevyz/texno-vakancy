import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:techno_vacancy/src/theme/app_colors.dart';
import 'package:techno_vacancy/src/theme/app_icons.dart';
import 'package:techno_vacancy/src/theme/app_images.dart';
import 'package:techno_vacancy/src/theme/app_routes.dart';
import 'package:techno_vacancy/src/theme/app_theme.dart';
import 'package:techno_vacancy/src/utils/cache.dart';
import 'package:techno_vacancy/src/widget/button_widget.dart';

import '../../widget/phone_formatter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController controllerPhone = TextEditingController();
  TextEditingController controllerPassword = TextEditingController();
  bool hasPhoneError = false;
  bool hasPasswordError = false;
  bool isObscureText = true;

  void validatePhone(String value) {
    final digits = value.replaceAll(' ', '');
    setState(() {
      hasPhoneError = digits.length != 9;
    });
  }

  void validatePassword(String value) {
    setState(() {
      hasPasswordError = value.length != 4;
    });
  }

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of(context);
    return Scaffold(
      body: Container(
        width: 1.sw,
        height: 1.sh,
        decoration: BoxDecoration(
          color: themeProvider.themeData().scaffoldBackgroundColor,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 68.w,
              height: 68.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                gradient: LinearGradient(
                  colors: [Color(0xff2563EB).withOpacity(0), Color(0xff2563EB)],
                ),
              ),
              padding: EdgeInsets.all(10.sp),
              child: SvgPicture.asset(
                AppIcons.information,
                color: Colors.white,
              ),
            ),
            Gap(22.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Texno",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30.sp,
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  "vacansiya",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30.sp,
                    color: AppColors.primary.withOpacity(0.5),
                  ),
                ),
              ],
            ),
            Gap(12.h),
            Text(
              "Xush kelibsiz! Tizimga kiring",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14.sp,
                color: Color(0xff64748B),
              ),
            ),
            Gap(50.h),
            Container(
              height: 56.h,
              width: 0.9.sw,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                color: themeProvider.themeMode().cardColor,
              ),
              padding: EdgeInsets.all(16.sp),
              alignment: Alignment.center,
              child: TextField(
                controller: controllerPhone,
                keyboardType: TextInputType.number,
                onChanged: validatePhone,
                inputFormatters: [PhoneInputFormatter()],
                style: TextStyle(
                  fontSize: 16.sp,
                  color: themeProvider.themeMode().textColor,
                ),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  prefixIcon: SvgPicture.asset(AppIcons.phone),
                  hintText: "90 123 45 67",
                  hintStyle: TextStyle(
                    fontSize: 16.sp,
                    color: themeProvider.themeMode().secondaryText,
                  ),
                ),
              ),
            ),
            if (hasPhoneError)
              Padding(
                padding: EdgeInsets.only(top: 6.h, left: 20.w),
                child: Row(
                  children: [
                    Text(
                      "Telefon raqam noto‘g‘ri",
                      style: TextStyle(color: Colors.red, fontSize: 13.sp),
                    ),
                  ],
                ),
              ),
            Gap(30.h),
            Container(
              height: 56.h,
              width: 0.9.sw,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                color: themeProvider.themeMode().cardColor,
              ),
              padding: EdgeInsets.all(16.sp),
              alignment: Alignment.center,
              child: TextField(
                controller: controllerPassword,
                keyboardType: TextInputType.number,
                obscureText: isObscureText,
                maxLength: 4,
                onChanged: validatePassword,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
                style: TextStyle(
                  fontSize: 16.sp,
                  color: themeProvider.themeMode().textColor,
                ),
                decoration: InputDecoration(
                  counterText: "",
                  // maxLength yozuvini olib tashlaydi
                  border: InputBorder.none,
                  prefixIcon: SvgPicture.asset(AppIcons.password),
                  hintText: "Parolingiz",
                  hintStyle: TextStyle(
                    fontSize: 16.sp,
                    color: themeProvider.themeMode().secondaryText,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isObscureText = !isObscureText;
                      });
                    },
                    icon: Icon(
                      isObscureText ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
              ),
            ),

            if (hasPasswordError)
              Padding(
                padding: EdgeInsets.only(top: 6.h, left: 20.w),
                child: Row(
                  children: [
                    Text(
                      "Parol 4 ta raqamdan iborat bo‘lishi kerak",
                      style: TextStyle(color: Colors.red, fontSize: 13.sp),
                    ),
                  ],
                ),
              ),
            Gap(24.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: ButtonWidget(
                buttonName: "Login",
                onTap: () {
                  // 1️⃣ Telefon raqamni toza raqamga aylantiramiz
                  final phoneDigits = controllerPhone.text.replaceAll(' ', '');

                  // 2️⃣ Tekshirish
                  setState(() {
                    hasPhoneError = phoneDigits.length != 9;
                    hasPasswordError = controllerPassword.text.length != 4;
                  });

                  // 3️⃣ Agar hammasi to‘g‘ri bo‘lsa
                  if (!hasPhoneError && !hasPasswordError) {
                    CacheService.saveToken("true");
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.main,
                      (route) => false,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

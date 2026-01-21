import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:techno_vacancy/src/theme/app_routes.dart';
import 'package:techno_vacancy/src/theme/app_images.dart';
import 'package:techno_vacancy/src/theme/app_theme.dart';
import 'package:techno_vacancy/src/utils/cache.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;

      final token = CacheService.getToken();

      if (token.isEmpty) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.login,
              (route) => false,
        );
      } else {
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.main, // token bo‘lsa
              (route) => false,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: themeProvider.themeData().scaffoldBackgroundColor,
      body: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(100.r),
          child: Image.asset(
            AppImages.appIcon,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

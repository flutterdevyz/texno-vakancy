import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:techno_vacancy/src/theme/app_routes.dart';
import 'package:techno_vacancy/src/theme/app_theme.dart';
import 'package:techno_vacancy/src/ui/auth/login_screen.dart';
import 'package:techno_vacancy/src/ui/main/main_screen.dart';
import 'package:techno_vacancy/src/ui/splash/splash_screen.dart';
import 'package:techno_vacancy/src/utils/cache.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Cache ni ishga tushirish
  await CacheService.init();

  // SharedPreferences dan token va theme olish
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token") ?? "";
  final isLightTheme = prefs.getBool("isLightTheme") ?? true; // default: true

  runApp(AppStart(isLightTheme: isLightTheme, token: token));
}

final RegExp _priceRegex = RegExp(r'(\d)(?=(\d{3})+(?!\d))');

String priceFormat(num number) {
  if (number == number.toInt()) {
    return number.toInt().toString().replaceAllMapped(
      _priceRegex,
      (m) => '${m[1]} ',
    );
  }
  return number
      .toStringAsFixed(2)
      .replaceAllMapped(_priceRegex, (m) => '${m[1]} ');
}

class AppStart extends StatelessWidget {
  final bool isLightTheme;
  final String token;

  const AppStart({super.key, required this.isLightTheme, required this.token});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(isLightTheme: isLightTheme),
        ),
      ],
      child: MyApp(token: token),
    );
  }
}

class MyApp extends StatelessWidget {
  static final navigatorKey = GlobalKey<NavigatorState>();
  static final scaffoldKey = GlobalKey<ScaffoldState>();
  static final messengerKey = GlobalKey<ScaffoldMessengerState>();

  final String token;

  const MyApp({Key? key, required this.token}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    return ScreenUtilInit(
      designSize: const Size(375, 833),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          routes: routes,
          title: 'Texno Park',
          theme: themeProvider.themeData(),
          darkTheme: ThemeData.dark(),
          // themeMode: themeProvider.themeMode,
          // ⚡ shu yerda null xatosi yo'q
          navigatorKey: navigatorKey,
          scaffoldMessengerKey: messengerKey,
          home: SplashScreen(),
        );
      },
      child: const SplashScreen(),
    );
  }
}

final routes = {
  AppRoutes.login: (context) => LoginScreen(),
  AppRoutes.main: (context) => MainScreen(),
};

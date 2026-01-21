import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:techno_vacancy/src/theme/app_icons.dart';
import 'package:techno_vacancy/src/ui/main/home/home_screen.dart';
import 'package:techno_vacancy/src/ui/main/student/student_screen.dart';

import '../../theme/app_theme.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int currentIndex = 0;
  List<Widget> pages = [
    HomeScreen(),
    StudentScreen(),
    Center(child: Text("profile")),
  ];

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of(context);
    return Scaffold(
      backgroundColor: themeProvider.themeData().scaffoldBackgroundColor,
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: themeProvider.themeData().scaffoldBackgroundColor,
        selectedItemColor: themeProvider.themeData().primaryColor,
        unselectedItemColor: Colors.grey,
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              currentIndex == 0 ? AppIcons.homeActive : AppIcons.homeUnActive,
            ),
            label: "Asosiy",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              currentIndex == 1
                  ? AppIcons.studentActive
                  : AppIcons.studentUnactive,
              width: 24.w,
              height: 24.h,
            ),
            label: "O'quvchilar",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              currentIndex == 2
                  ? AppIcons.profileActive
                  : AppIcons.personUnactive,
            ),
            label: "profile",
          ),
        ],
      ),
    );
  }
}

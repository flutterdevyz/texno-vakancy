import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:techno_vacancy/src/model/student_model.dart';
import 'package:techno_vacancy/src/theme/app_colors.dart';
import 'package:techno_vacancy/src/theme/app_theme.dart';
import 'package:techno_vacancy/src/ui/main/student/student_details_screen.dart';
import 'package:techno_vacancy/src/widget/student_widget.dart';

import '../../../model/vacancy_model.dart';

class StudentScreen extends StatefulWidget {
  const StudentScreen({super.key});

  @override
  State<StudentScreen> createState() => _StudentScreenState();
}

class _StudentScreenState extends State<StudentScreen> {
  String searchQuery = "";

  List<StudentModel> getFilteredList(List<StudentModel> list) {
    if (searchQuery.isEmpty) return list;

    return list.where((student) {
      final query = searchQuery.toLowerCase();
      return student.name.toLowerCase().contains(query);
    }).toList();
  }

  List<StudentModel> studentModel = [
    StudentModel(
      name: "Muhammadsodiq Kozimov",
      group: "Mobile Development Guruhi",
      numberOfVacancies: 3,
      jobName: 'Senior Product Designer',
      status: 'Jarayonda',
    ),
    StudentModel(
      name: "Dilshodbek Rayimjonov ",
      group: "Mobile Development Guruhi",
      numberOfVacancies: 3,
      jobName: 'Senior Product Designer',
      status: 'Bajarildi',
    ),
    StudentModel(
      name: "Shahlo G'ulomova",
      group: "Mobile Development Guruhi",
      numberOfVacancies: 3,
      jobName: 'Senior Product Designer',
      status: 'Jarayonda',
    ),
    StudentModel(
      name: "Azizbek Toshmatov",
      group: "Mobile Development Guruhi",
      numberOfVacancies: 3,
      jobName: 'Senior Product Designer',
      status: 'Bajarildi',
    ),
    StudentModel(
      name: "Madina Akramova",
      group: "Mobile Development Guruhi",
      numberOfVacancies: 3,
      jobName: 'Senior Product Designer',
      status: 'Bajarildi',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of(context);
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "O‘quvchilar ro‘yxati",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Color(0xff0F172A),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size(1.sw, 50.h),
          child: Container(
            width: 0.9.sw,
            height: 48.h,
            decoration: BoxDecoration(
              color: Color(0xffFFFFFF),
              border: Border.all(color: Color(0xffBFDBFE), width: 0.67),
              boxShadow: [
                BoxShadow(
                  blurRadius: 2,
                  offset: Offset(0, 1),
                  color: Colors.black.withOpacity(0.1),
                ),
                BoxShadow(
                  blurRadius: 3,
                  offset: Offset(0, 1),
                  color: Colors.black.withOpacity(0.1),
                ),
              ],
              borderRadius: BorderRadius.circular(16.r),
            ),
            alignment: Alignment.center,
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              style: TextStyle(
                fontSize: 16.sp,
                color: themeProvider.themeMode().textColor,
              ),
              scrollPadding: EdgeInsets.zero,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "Qidirish...",
                hintStyle: TextStyle(
                  fontSize: 16.sp,
                  color: themeProvider.themeMode().textColor.withOpacity(0.5),
                ),
                prefixIcon: Icon(Icons.search, size: 30.sp),
              ),
            ),
          ),
        ),
      ),
      body: Builder(
        builder: (context) {
          final filteredStudents = getFilteredList(studentModel);
          return ListView.builder(
            itemCount: filteredStudents.length,
            itemBuilder: (ctx, index) {
              return StudentWidget(
                studentModel: filteredStudents[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (builder) => StudentDetailsScreen(
                        studentModel: studentModel[index],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

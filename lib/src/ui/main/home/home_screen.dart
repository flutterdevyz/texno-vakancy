import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:techno_vacancy/src/model/vacancy_model.dart';
import 'package:techno_vacancy/src/ui/main/home/vacancy_detail_screen.dart';
import 'package:techno_vacancy/src/widget/vacancy_widget.dart';

import '../../../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  String searchQuery = "";

  List<VacancyModel> getFilteredList(List<VacancyModel> list) {
    if (searchQuery.isEmpty) return list;


    return list.where((vacancy) {
      final query = searchQuery.toLowerCase();
      return vacancy.title.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  List<VacancyModel> allVacancy = [
    VacancyModel(
      status: "Qilinmagan",
      title: " Mobile",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. \n\nFigma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.Asosiy vazifalar: prototiplash, foydalanuvchi interfeyslarini vizuallashtirish va dasturchilar bilan birgalikda dizaynni amalga oshirish jarayonini nazorat qilish.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
      time: '2 soat oldin',
    ),
    VacancyModel(
      status: "Qilinmagan",
      title: "Senior UI/UX Dizayner",
      time: '2 soat oldin',
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Qilinmagan",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
      time: '2 soat oldin',
    ),
    VacancyModel(
      status: "Qilinmagan",
      title: "Senior UI/UX Dizayner",
      time: '2 soat oldin',
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Qilindi",
      time: '2 soat oldin',
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Qilinmagan",
      time: '2 soat oldin',
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Olingan",
      time: '2 soat oldin',
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Qilinmagan",
      time: '2 soat oldin',
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Olingan",
      time: '2 soat oldin',
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Qilindi",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      time: '2 soat oldin',
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Qilinmagan",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      time: '2 soat oldin',
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Qilindi",
      title: "Senior UI/UX Dizayner",
      time: '2 soat oldin',
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
  ];
  List<VacancyModel> received = [
    VacancyModel(
      status: "Olingan",
      time: '2 soat oldin',
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Olingan",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      time: '2 soat oldin',
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Olingan",
      title: "Senior UI/UX Dizayner",
      time: '2 soat oldin',
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Olingan",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      time: '2 soat oldin',
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Olingan",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      time: '2 soat oldin',
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      status: "Olingan",
      title: "Senior UI/UX Dizayner",
      time: '2 soat oldin',
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
  ];
  List<VacancyModel> done = [
    VacancyModel(
      time: '2 soat oldin',
      status: "Qilindi",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      time: '2 soat oldin',
      status: "Qilindi",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      time: '2 soat oldin',
      status: "Qilindi",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      time: '2 soat oldin',
      status: "Qilindi",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      time: '2 soat oldin',
      status: "Qilindi",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      time: '2 soat oldin',
      status: "Qilindi",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
  ];
  List<VacancyModel> notDone = [
    VacancyModel(
      time: '2 soat oldin',
      status: "Qilinmagan",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      time: '2 soat oldin',
      status: "Qilinmagan",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      time: '2 soat oldin',
      status: "Qilinmagan",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      time: '2 soat oldin',
      status: "Qilinmagan",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
    VacancyModel(
      time: '2 soat oldin',
      status: "Qilinmagan",
      title: "Senior UI/UX Dizayner",
      label:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba.",
      description:
          "Mobil ilovalar uchun zamonaviy interfeyslar yaratish va foydalanuvchi tajribasini yaxshilash bo'yicha kamida 3 yillik tajriba. Figma bilan mukammal ishlash, dizayn tizimlari (Design Systems) bilan tajriba va foydalanuvchi tadqiqotlarini o'tkazish qobiliyati talab qilinadi.",
      jobPerson: "Mobile Apps",
      jobPersonName: "Kutilmoqda...",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Provider orqali themeProvider ni olish
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: themeProvider.themeData().scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: themeProvider.themeData().scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Vakansiyalar",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24.w,
            color: themeProvider.themeMode().textColor,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size(1.sw, 0.15.sh),
          child: Column(
            children: [
              Container(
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
                      color: themeProvider.themeMode().textColor.withOpacity(
                        0.5,
                      ),
                    ),
                    prefixIcon: Icon(Icons.search, size: 30.sp),
                  ),
                ),
              ),
              Gap(16.h),
              TabBar(
                controller: tabController,
                isScrollable: false,
                labelColor: Colors.blueAccent,
                labelPadding: EdgeInsets.zero,
                unselectedLabelColor: Colors.grey,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                ),
                unselectedLabelStyle: TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 14.sp,
                ),
                indicator: UnderlineTabIndicator(
                  borderSide: BorderSide(
                    width: 4.0.w,
                    color: Colors.blueAccent,
                  ),
                ),
                tabs: [
                  Expanded(child: Tab(text: "Barchasi")),
                  Expanded(child: Tab(text: "Olingan")),
                  Expanded(child: Tab(text: "Qilib bo'lingan")),
                  Expanded(child: Tab(text: "Qilinmagan")),
                ],
              ),
              SizedBox(height: 8.h),
            ],
          ),
        ),
      ),

      body: TabBarView(
        controller: tabController,
        children: [
          /// 🔹 BARCHASI
          Builder(builder: (context) {
            final filteredAll = getFilteredList(allVacancy);
            return ListView.builder(
              itemCount: filteredAll.length,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemBuilder: (ctx, index) {
                return VacancyWidget(
                  vacancyModel: filteredAll[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VacancyDetailScreen(
                          vacancyModel: filteredAll[index],
                        ),
                      ),
                    );
                  },
                );
              },
            );
          }),

          /// 🔹 OLINGAN
          Builder(builder: (context) {
            final filteredReceived = getFilteredList(received);
            return ListView.builder(
              itemCount: filteredReceived.length,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemBuilder: (ctx, index) {
                return VacancyWidget(
                  vacancyModel: filteredReceived[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VacancyDetailScreen(
                          vacancyModel: filteredReceived[index],
                        ),
                      ),
                    );
                  },
                );
              },
            );
          }),

          /// 🔹 QILIB BO‘LINGAN
          Builder(builder: (context) {
            final filteredDone = getFilteredList(done);
            return ListView.builder(
              itemCount: filteredDone.length,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemBuilder: (ctx, index) {
                return VacancyWidget(
                  vacancyModel: filteredDone[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VacancyDetailScreen(
                          vacancyModel: filteredDone[index],
                        ),
                      ),
                    );
                  },
                );
              },
            );
          }),

          /// 🔹 QILINMAGAN
          Builder(builder: (context) {
            final filteredNotDone = getFilteredList(notDone);
            return ListView.builder(
              itemCount: filteredNotDone.length,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemBuilder: (ctx, index) {
                return VacancyWidget(
                  vacancyModel: filteredNotDone[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VacancyDetailScreen(
                          vacancyModel: filteredNotDone[index],
                        ),
                      ),
                    );
                  },
                );
              },
            );
          }),
        ],
      ),
    );
  }
}

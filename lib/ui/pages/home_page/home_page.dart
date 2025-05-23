import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ads_app_fitness_model/controllers/page_controllers/home_controller.dart';
import 'package:ads_app_fitness_model/ui/style.dart';
import 'package:ads_app_fitness_model/ui/pages/calculator_page/calculator_page.dart';
import 'package:ads_app_fitness_model/ui/pages/timer_page/timer_page.dart';
import 'package:ads_app_fitness_model/ui/pages/exercises_page/exercises_page.dart';
import 'package:ads_app_fitness_model/ui/pages/achievements_page/achievements_page.dart';

part 'components/home_nav_bar.dart';

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final HomeController _ctrl = Get.put(HomeController());

  final List<Widget> _pages = [
    CalculatorPage(),
    TimerPage(),
    ExercisesPage(),
    AchievementsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      extendBody: true,
      body: Obx(() => _pages[_ctrl.currentIndex]),
      bottomNavigationBar: HomeNavBar(ctrl: _ctrl),
    );
  }
}

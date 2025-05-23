import 'dart:async';
import 'dart:math' as math;
import 'package:ads_app_fitness_model/ui/pages/add_history_page/add_history_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ads_app_fitness_model/controllers/page_controllers/calculator_controller.dart';
import 'package:ads_app_fitness_model/ui/style.dart';
import 'package:ads_app_fitness_model/ui/widgets/layout/page_layout.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/app_text.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/app_svg.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/custom_bounce_effect.dart';

part 'components/animated_gradient_ring.dart';
part 'components/month_picker.dart';
part 'components/day_picker.dart';
part 'components/bottom_content.dart';
part 'components/stat_card.dart';
part 'components/bounce_animation.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({Key? key}) : super(key: key);

  @override
  _CalculatorPageState createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final CalculatorController _ctrl = Get.put(CalculatorController());
  late final PageController _monthCtrl;
  late PageController _dayCtrl;
  final int _initialMonthPage = 5000;

  @override
  void initState() {
    super.initState();
    _monthCtrl = PageController(initialPage: _initialMonthPage)
      ..addListener(() {
        final page = _monthCtrl.page?.round() ?? _initialMonthPage;
        _ctrl.setMonthOffset(page - _initialMonthPage);
        _initDayController();
      });
    _initDayController();
  }

  void _initDayController() {
    final days = _ctrl.monthDays;
    final today = _ctrl.selectedDate;
    final idx = days.indexWhere(
      (d) =>
          d.year == today.year && d.month == today.month && d.day == today.day,
    );
    _dayCtrl = PageController(
      initialPage: idx >= 0 ? idx : 0,
      viewportFraction: 0.2,
    );
    setState(() {});
  }

  void _changeMonth(int delta) {
    _monthCtrl.animateToPage(
      _initialMonthPage + _ctrl.monthOffset + delta,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _monthCtrl.dispose();
    _dayCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageLayout(
      bgLinearColors: [AppColors.gray, AppColors.black],
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: -430.sp,
            top: -430.sp,
            child: Image.asset(
              'assets/images/runner.png',
              width: MediaQuery.of(context).size.width * 2.7,
              fit: BoxFit.fill,
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 0),
                  child: AppText(
                    'Calorie Calculator',
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                    center: false,
                  ),
                ),
                SizedBox(height: 8.h),
                MonthPicker(
                  controller: _monthCtrl,
                  onPrev: () => _changeMonth(-1),
                  onNext: () => _changeMonth(1),
                ),
                SizedBox(height: 8.h),
                Obx(
                  () => DayPicker(
                    controller: _dayCtrl,
                    daysObs: _ctrl.monthDays,
                    selectedDateObs: _ctrl.selectedDate,
                    onPageChanged: _ctrl.selectDate,
                  ),
                ),
                SizedBox(height: 24.h),
                Expanded(child: BottomContent(controller: _ctrl)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ads_app_fitness_model/controllers/page_controllers/timer_controller.dart';
import 'package:ads_app_fitness_model/ui/style.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/app_text.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/custom_bounce_effect.dart';
import 'package:ads_app_fitness_model/ui/widgets/layout/page_layout.dart';

part 'components/timer_display.dart';
part 'components/settings_section.dart';
part 'components/duration_setting.dart';
part 'components/switch_setting.dart';

class TimerPage extends StatelessWidget {
  const TimerPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(TimerController());
    return PageLayout(
      bgLinearColors: [AppColors.gray, AppColors.black],
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  'Timer',
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                  center: false,
                ),
                SizedBox(height: 16.h),
                TimerDisplay(controller: ctrl),
                SizedBox(height: 24.h),
                AppText(
                  'Settings',
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                  center: false,
                ),
                SizedBox(height: 16.h),
                SettingsSection(controller: ctrl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ads_app_fitness_model/controllers/common/achivement_controller.dart';
import 'package:ads_app_fitness_model/ui/style.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/app_text.dart';
import 'package:ads_app_fitness_model/ui/widgets/layout/page_layout.dart';

class AchievementsPage extends StatefulWidget {
  const AchievementsPage({Key? key}) : super(key: key);

  @override
  _AchievementsPageState createState() => _AchievementsPageState();
}

class _AchievementsPageState extends State<AchievementsPage>
    with SingleTickerProviderStateMixin {
  final AchievementController _ctrl = Get.find<AchievementController>();
  late final AnimationController _animationController;
  late final List<Animation<Offset>> _slideAnimations;
  late final List<Animation<double>> _fadeAnimations;

  @override
  void initState() {
    super.initState();
    final count = _ctrl.achievements.length;
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300 * count),
    )..forward();

    _slideAnimations = List.generate(count, (i) {
      final start = i / (count * 1.0);
      final end = (i + 1) / (count * 1.0);
      return Tween<Offset>(begin: Offset(0, 0.2), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );
    });

    _fadeAnimations = List.generate(count, (i) {
      final start = i / (count * 1.0);
      final end = (i + 1) / (count * 1.0);
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(start, end, curve: Curves.easeIn),
        ),
      );
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageLayout(
      bgLinearColors: [AppColors.gray, AppColors.black],
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
              child: AppText(
                'Achievements',
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
                center: false,
              ),
            ),
            Expanded(
              child: Obx(() {
                final list = _ctrl.achievements;
                return ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  itemCount: list.length,
                  itemBuilder: (_, i) {
                    final a = list[i];
                    final unlocked = a.received;
                    final baseColor =
                        i.isEven ? AppColors.purple : AppColors.green;
                    final bgColor = unlocked ? baseColor : AppColors.gray;
                    final barColor = unlocked ? AppColors.black : baseColor;
                    final textColor =
                        unlocked ? AppColors.black : AppColors.white;

                    return SlideTransition(
                      position: _slideAnimations[i],
                      child: FadeTransition(
                        opacity: _fadeAnimations[i],
                        child: Container(
                          margin: EdgeInsets.only(bottom: 16.h),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 8.h,
                          ),
                          decoration: BoxDecoration(
                            color: bgColor,
                            borderRadius: BorderRadius.circular(16.sp),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    a.image,
                                    width: 90.sp,
                                    height: 90.sp,
                                  ),
                                  SizedBox(width: 12.w),
                                  Expanded(
                                    child: AppText(
                                      a.title,
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w600,
                                      color: textColor,
                                      center: false,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8.h),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.sp),
                                child: LinearProgressIndicator(
                                  value: a.currentCount / a.goalCount,
                                  minHeight: 8.h,
                                  backgroundColor: AppColors.white.withOpacity(
                                    0.3,
                                  ),
                                  valueColor: AlwaysStoppedAnimation(barColor),
                                ),
                              ),
                              SizedBox(height: 4.h),
                              AppText(
                                '${a.currentCount}/${a.goalCount}',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: textColor,
                                center: false,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

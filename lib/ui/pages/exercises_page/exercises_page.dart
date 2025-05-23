import 'package:ads_app_fitness_model/controllers/common/achivement_controller.dart';
import 'package:ads_app_fitness_model/controllers/page_controllers/exercises_controller.dart';
import 'package:ads_app_fitness_model/ui/style.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/app_text.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/custom_bounce_effect.dart';
import 'package:ads_app_fitness_model/ui/widgets/layout/page_layout.dart';
import 'package:ads_app_fitness_model/ui/pages/exercise_detail_page/exercise_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

part 'components/mode_toggle.dart';

class ExercisesPage extends StatefulWidget {
  const ExercisesPage({Key? key}) : super(key: key);

  @override
  _ExercisesPageState createState() => _ExercisesPageState();
}

class _ExercisesPageState extends State<ExercisesPage>
    with SingleTickerProviderStateMixin {
  late final ExercisesController ctrl;
  late final AchievementController ach;
  late final AnimationController _animController;
  late List<Animation<Offset>> _slideAnims;
  late List<Animation<double>> _fadeAnims;

  @override
  void initState() {
    super.initState();
    ctrl = Get.put(ExercisesController());
    ach = Get.find<AchievementController>();
    final count = ctrl.currentList.length;
    _animController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 100 * count),
    )..forward();

    _slideAnims = List.generate(count, (i) {
      final start = i / count;
      final end = (i + 1) / count;
      return Tween<Offset>(
        begin: const Offset(0, 0.2),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _animController,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );
    });

    _fadeAnims = List.generate(count, (i) {
      final start = i / count;
      final end = (i + 1) / count;
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _animController,
          curve: Interval(start, end, curve: Curves.easeIn),
        ),
      );
    });
  }

  @override
  void dispose() {
    _animController.dispose();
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
              padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 0),
              child: AppText(
                'Exercises',
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
                center: false,
              ),
            ),
            Obx(
              () => ModeToggle(
                isDance: ctrl.isDance.value,
                onToggle: (d) {
                  ctrl.toggleMode(d);
                  _animController.reset();
                  _animController.duration = Duration(
                    milliseconds: 200 * ctrl.currentList.length,
                  );
                  _slideAnims = List.generate(ctrl.currentList.length, (i) {
                    final start = i / ctrl.currentList.length;
                    final end = (i + 1) / ctrl.currentList.length;
                    return Tween<Offset>(
                      begin: const Offset(0, 0.2),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: _animController,
                        curve: Interval(start, end, curve: Curves.easeOut),
                      ),
                    );
                  });
                  _fadeAnims = List.generate(ctrl.currentList.length, (i) {
                    final start = i / ctrl.currentList.length;
                    final end = (i + 1) / ctrl.currentList.length;
                    return Tween<double>(begin: 0.0, end: 1.0).animate(
                      CurvedAnimation(
                        parent: _animController,
                        curve: Interval(start, end, curve: Curves.easeIn),
                      ),
                    );
                  });
                  _animController.forward();
                },
              ),
            ),
            Expanded(
              child: Obx(() {
                final list = ctrl.currentList;
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: list.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8.w,
                      mainAxisSpacing: 8.h,
                      childAspectRatio: 0.95,
                    ),
                    itemBuilder: (_, i) {
                      final ex = list[i];
                      final row = i ~/ 2;
                      final col = i % 2;
                      final bg =
                          (row + col) % 2 == 0
                              ? AppColors.purple
                              : AppColors.green;

                      return SlideTransition(
                        position: _slideAnims[i],
                        child: FadeTransition(
                          opacity: _fadeAnims[i],
                          child: CustomBounceEffect(
                            onTap: () {
                              ach.incrementProgress(9, 1);
                              ach.incrementProgress(10, 1);
                              Get.to(() => ExerciseDetailPage(exercise: ex));
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: bg,
                                borderRadius: BorderRadius.circular(20.sp),
                              ),
                              padding: EdgeInsets.all(10.sp),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                        16.sp,
                                      ),
                                      child: Image.asset(
                                        ex.image,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Center(
                                    child: AppText(
                                      ex.title,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.black,
                                      center: true,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

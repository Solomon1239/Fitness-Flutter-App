import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:ads_app_fitness_model/data/models/exercise_model.dart';
import 'package:ads_app_fitness_model/ui/style.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/app_svg.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/app_text.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/custom_bounce_effect.dart';
import 'package:ads_app_fitness_model/ui/widgets/layout/page_layout.dart';
import 'package:percent_indicator/percent_indicator.dart';

class ExerciseDetailPage extends StatefulWidget {
  final ExerciseModel exercise;
  const ExerciseDetailPage({Key? key, required this.exercise})
    : super(key: key);

  @override
  State<ExerciseDetailPage> createState() => _ExerciseDetailPageState();
}

class _ExerciseDetailPageState extends State<ExerciseDetailPage> {
  final Flutter3DController _controller = Flutter3DController();

  @override
  Widget build(BuildContext context) {
    final ex = widget.exercise;
    final clipName = ex.title.replaceAll(' ', '');
    final isModelLoaded = true.obs;
    final loadProgress = 0.0.obs;

    return PageLayout(
      bgLinearColors: [AppColors.gray, AppColors.black],
      child: SafeArea(
        child: NotificationListener<OverscrollIndicatorNotification>(
          onNotification: (overscroll) {
            overscroll.disallowIndicator();
            return true;
          },
          child: SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 24.h),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 16.h,
                  ),
                  child: Row(
                    children: [
                      CustomBounceEffect(
                        onTap: () => Get.back(),
                        child: AppSvg(
                          icon: 'assets/icons/back.svg',
                          size: Size(24.sp, 24.sp),
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: AppText(
                          ex.title,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                          center: false,
                        ),
                      ),
                    ],
                  ),
                ),

                Obx(
                  () => Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: SizedBox(
                      height: 0.4.sh,
                      child: Stack(
                        children: [
                          Flutter3DViewer(
                            progressBarColor: Colors.transparent,
                            src: ex.animationAsset,
                            controller: _controller,
                            onProgress: (progressValue) {
                              loadProgress.value = progressValue;
                              isModelLoaded.value = progressValue < 1.0;
                            },
                            onLoad:
                                (modelAddress) async =>
                                    _controller.playAnimation(
                                      animationName: clipName,
                                      loopCount: 0,
                                    ),
                            onError: (err) => debugPrint('3D load error: $err'),
                          ),
                          if (isModelLoaded.value)
                            Center(
                              child: CircularPercentIndicator(
                                radius: 80.sp,
                                lineWidth: 15.sp,
                                percent: loadProgress.value,
                                animation: true,
                                animateFromLastPercent: true,
                                center: AppText(
                                  "${(loadProgress.value * 100).toStringAsFixed(0)}%",
                                  fontSize: 24.sp,
                                ),
                                progressColor: AppColors.green,
                                backgroundColor: AppColors.white,
                                circularStrokeCap: CircularStrokeCap.round,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 16.h),

                SectionCard(
                  title: 'Technique',
                  content: ex.technique,
                  color: AppColors.green,
                ),

                SizedBox(height: 12.h),

                SectionCard(
                  title: 'Mistakes',
                  content: ex.mistakes,
                  color: AppColors.purple,
                ),

                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SectionCard extends StatelessWidget {
  final String title;
  final String content;
  final Color color;

  const SectionCard({
    required this.title,
    required this.content,
    required this.color,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            title,
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.white,
            center: false,
          ),
          SizedBox(height: 8.h),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12.sp),
            ),
            padding: EdgeInsets.all(16.sp),
            child: AppText(
              content,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
              center: false,
            ),
          ),
        ],
      ),
    );
  }
}

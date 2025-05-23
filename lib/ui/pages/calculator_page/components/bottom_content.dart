part of '../calculator_page.dart';

class BottomContent extends StatelessWidget {
  final CalculatorController controller;
  const BottomContent({required this.controller, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 24.h),
      child: Column(
        children: [
          Center(
            child: Obx(() {
              final p = controller.progress.clamp(0.0, 1.0);
              return Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedGradientRing(
                    progress: p,
                    size: 0.5.sw,
                    stroke: 18.sp,
                    colors: const [AppColors.green, AppColors.purple],
                    bgColor: AppColors.white.withOpacity(0.15),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Goal',
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black45,
                              blurRadius: 4.sp,
                              offset: Offset(2.sp, 2.sp),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 4.h),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '${controller.burnedCalories}',
                              style: TextStyle(
                                fontSize: 28.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.white,
                              ),
                            ),
                            TextSpan(
                              text: ' / ',
                              style: TextStyle(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.white,
                              ),
                            ),
                            TextSpan(
                              text: '${controller.goalCalories}',
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              );
            }),
          ),
          SizedBox(height: 24.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Row(
              children: [
                Expanded(
                  child: Obx(
                    () => StatCard(
                      title: 'Eaten',
                      value: '${controller.eatenCalories}',
                      bgColor: AppColors.green,
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Obx(
                    () => StatCard(
                      title: 'Burned',
                      value: '${controller.burnedCalories}',
                      bgColor: AppColors.purple,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Row(
              children: [
                AppText(
                  'History',
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                  center: false,
                ),
                Spacer(),
                BounceAnimation(
                  interval: Duration(seconds: 3),
                  child: CustomBounceEffect(
                    onTap: () => Get.to(() => AddHistoryPage()),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(20.sp),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4.sp,
                            offset: Offset(0, 2.sp),
                          ),
                        ],
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 50.w,
                        vertical: 6.h,
                      ),
                      child: AppSvg(
                        icon: 'assets/icons/plus.svg',
                        size: Size(24.sp, 24.sp),
                        color: AppColors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Obx(() {
            final list = controller.entriesForSelectedDay;
            if (list.isEmpty) {
              return Padding(
                padding: EdgeInsets.only(top: 32.h),
                child: AppText(
                  'No entries for this day',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.white,
                  center: false,
                ),
              );
            }
            return ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              itemCount: list.length,
              separatorBuilder: (_, __) => SizedBox(height: 12.h),
              itemBuilder: (_, i) {
                final e = list[i];
                final bg = i.isEven ? AppColors.purple : AppColors.green;
                return Dismissible(
                  key: ValueKey(e.id),
                  direction: DismissDirection.endToStart,
                  background: const SizedBox.shrink(),
                  onDismissed: (_) => controller.removeEntry(e.id),
                  child: CustomBounceEffect(
                    onTap: () => Get.to(() => AddHistoryPage(entry: e)),
                    child: Container(
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(16.sp),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4.sp,
                            offset: Offset(0, 2.sp),
                          ),
                        ],
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 12.h,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: AppText(
                              e.isMeal ? e.subtype.capitalizeFirst! : 'Workout',
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.black,
                              center: false,
                            ),
                          ),
                          AppText(
                            '${e.calories} kcal',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.black,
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
        ],
      ),
    );
  }
}

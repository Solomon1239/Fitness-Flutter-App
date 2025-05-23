part of '../timer_page.dart';

class TimerDisplay extends StatelessWidget {
  final TimerController controller;

  const TimerDisplay({required this.controller, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Obx(() {
        final seconds = controller.timeLeft;
        final minutesPart = (seconds ~/ 60).toString().padLeft(2, '0');
        final secondsPart = (seconds % 60).toString().padLeft(2, '0');
        final phaseLabel = controller.isWorkPhase ? 'Work' : 'Rest';
        return Container(
          width: double.infinity,
          height: 260.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.green, AppColors.purple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16.sp),
          ),
          padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  AppText(
                    phaseLabel,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                    center: false,
                  ),
                  SizedBox(height: 8.h),
                  AppText(
                    '$minutesPart:$secondsPart',
                    fontSize: 48.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomBounceEffect(
                      onTap:
                          () =>
                              controller.isRunning
                                  ? controller.stop()
                                  : controller.start(),
                      child: Container(
                        height: 48.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.green,
                          borderRadius: BorderRadius.circular(12.sp),
                        ),
                        child: AppText(
                          controller.isRunning ? 'Stop' : 'Start',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: CustomBounceEffect(
                      onTap: () => controller.addSeconds(15),
                      child: Container(
                        height: 48.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12.sp),
                        ),
                        child: AppText(
                          '+15 s',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}

part of '../calculator_page.dart';

class MonthPicker extends StatelessWidget {
  final PageController controller;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const MonthPicker({
    required this.controller,
    required this.onPrev,
    required this.onNext,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: SizedBox(
        height: 48.h,
        child: Stack(
          alignment: Alignment.center,
          children: [
            PageView.builder(
              controller: controller,
              itemBuilder:
                  (_, __) => Center(
                    child: Obx(() {
                      final month =
                          Get.find<CalculatorController>().currentMonth;
                      return AppText(
                        DateFormat('MMMM yyyy').format(month),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                        center: false,
                      );
                    }),
                  ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: CustomBounceEffect(
                onTap: onPrev,
                child: AppSvg(
                  icon: 'assets/icons/back.svg',
                  size: Size(24.sp, 24.sp),
                  color: AppColors.white,
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: CustomBounceEffect(
                onTap: onNext,
                child: AppSvg(
                  icon: 'assets/icons/forward.svg',
                  size: Size(24.sp, 24.sp),
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

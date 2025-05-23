part of '../calculator_page.dart';

class DayPicker extends StatelessWidget {
  final PageController controller;
  final List<DateTime> daysObs;
  final DateTime selectedDateObs;
  final ValueChanged<DateTime> onPageChanged;

  const DayPicker({
    required this.controller,
    required this.daysObs,
    required this.selectedDateObs,
    required this.onPageChanged,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: PageView.builder(
        controller: controller,
        itemCount: daysObs.length,
        onPageChanged: (i) => onPageChanged(daysObs[i]),
        itemBuilder: (_, i) {
          final d = daysObs[i];
          final isSel =
              d.year == selectedDateObs.year &&
              d.month == selectedDateObs.month &&
              d.day == selectedDateObs.day;
          final bg =
              isSel
                  ? AppColors.white
                  : (i.isEven ? AppColors.purple : AppColors.green);

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            child: CustomBounceEffect(
              onTap: () {
                controller.animateToPage(
                  i,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
                onPageChanged(d);
              },
              child: Container(
                width: 60.w,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(20.sp),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4.sp,
                      offset: Offset(0, 2.sp),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText(
                      '${d.day}',
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                      center: false,
                    ),
                    SizedBox(height: 4.h),
                    AppText(
                      DateFormat('E').format(d),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black,
                      center: false,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

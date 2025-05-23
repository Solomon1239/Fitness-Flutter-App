part of '../add_history_page.dart';

class MealWorkoutToggle extends StatelessWidget {
  final bool isMeal;
  final ValueChanged<bool> onToggle;
  const MealWorkoutToggle({
    required this.isMeal,
    required this.onToggle,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final totalWidth = constraints.maxWidth;
          final height = 50.h;
          final selectorHeight = height * 0.7;
          final selectorTop = (height - selectorHeight) / 2;
          final inset = 8.w;
          final selectorWidth = totalWidth / 2 - inset * 2;
          return Stack(
            children: [
              Container(
                width: totalWidth,
                height: height,
                decoration: BoxDecoration(
                  color: AppColors.purple,
                  borderRadius: BorderRadius.circular(16.sp),
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                left: isMeal ? inset : totalWidth / 2 + inset,
                top: selectorTop,
                child: Container(
                  width: selectorWidth,
                  height: selectorHeight,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12.sp),
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomBounceEffect(
                      onTap: () => onToggle(true),
                      child: SizedBox(
                        height: height,
                        child: Center(
                          child: AppText(
                            'Meal',
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black,
                            center: false,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: CustomBounceEffect(
                      onTap: () => onToggle(false),
                      child: SizedBox(
                        height: height,
                        child: Center(
                          child: AppText(
                            'Workout',
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black,
                            center: false,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

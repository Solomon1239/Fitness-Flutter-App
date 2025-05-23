part of '../add_history_page.dart';

class MealSubToggle extends StatelessWidget {
  final int mealIdx;
  final ValueChanged<int> onChanged;
  static const _meals = ['breakfast', 'lunch', 'dinner'];
  const MealSubToggle({
    required this.mealIdx,
    required this.onChanged,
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
          final segmentWidth = (totalWidth - inset * 4) / 3;
          final left = inset + mealIdx * (segmentWidth + inset);
          return Stack(
            children: [
              Container(
                width: totalWidth,
                height: height,
                decoration: BoxDecoration(
                  color: AppColors.green,
                  borderRadius: BorderRadius.circular(16.sp),
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                left: left,
                top: selectorTop,
                child: Container(
                  width: segmentWidth,
                  height: selectorHeight,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12.sp),
                  ),
                ),
              ),
              Row(
                children: List.generate(3, (i) {
                  return Expanded(
                    child: CustomBounceEffect(
                      onTap: () => onChanged(i),
                      child: SizedBox(
                        height: height,
                        child: Center(
                          child: AppText(
                            _meals[i],
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black,
                            center: false,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          );
        },
      ),
    );
  }
}

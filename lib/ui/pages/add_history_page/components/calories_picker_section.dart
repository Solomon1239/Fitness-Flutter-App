part of '../add_history_page.dart';

class CaloriesPickerSection extends StatelessWidget {
  final int calories;
  final ValueChanged<int> onChanged;
  const CaloriesPickerSection({
    required this.calories,
    required this.onChanged,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.circular(16.sp),
      ),
      child: Row(
        children: [
          AppText(
            'Number of calories',
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
            center: false,
          ),
          Spacer(),
          CustomBounceEffect(
            onTap: () {
              int temp = calories;
              showCupertinoModalPopup<int>(
                context: context,
                builder:
                    (_) => Container(
                      height: 200.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16.sp),
                        ),
                      ),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerRight,
                            child: CustomBounceEffect(
                              onTap: () => Navigator.of(context).pop(temp),
                              child: Padding(
                                padding: EdgeInsets.all(12.sp),
                                child: AppText(
                                  'Done',
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.purple,
                                  center: false,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: CupertinoPicker(
                              backgroundColor: Colors.white,
                              itemExtent: 32.h,
                              scrollController: FixedExtentScrollController(
                                initialItem: (calories / 10).round(),
                              ),
                              onSelectedItemChanged: (i) => temp = i * 10,
                              children: List.generate(
                                201,
                                (i) => Center(
                                  child: AppText(
                                    '${i * 10}',
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.black,
                                    center: false,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
              ).then((v) {
                if (v != null) onChanged(v);
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14.sp),
              ),
              child: AppText(
                '$calories kcal',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
                center: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

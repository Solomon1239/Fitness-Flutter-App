part of '../timer_page.dart';

class DurationSetting extends StatelessWidget {
  final String label;
  final int value;
  final Color gradientColor;
  final ValueChanged<int> onChanged;

  const DurationSetting({
    required this.label,
    required this.value,
    required this.gradientColor,
    required this.onChanged,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int temp = value;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: gradientColor,
        borderRadius: BorderRadius.circular(12.sp),
      ),
      child: Row(
        children: [
          Expanded(
            child: AppText(
              label,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
              center: false,
            ),
          ),
          CustomBounceEffect(
            onTap: () {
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
                                  color: gradientColor,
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
                                initialItem: value,
                              ),
                              onSelectedItemChanged: (i) => temp = i,
                              children: List.generate(
                                301,
                                (i) => Center(
                                  child: AppText(
                                    '$i s',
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
              ).then((val) {
                if (val != null) onChanged(val);
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12.sp),
              ),
              child: AppText(
                '${value}s',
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

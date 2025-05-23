part of '../timer_page.dart';

class SwitchSetting extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color activeColor;

  const SwitchSetting({
    required this.label,
    required this.value,
    required this.onChanged,
    required this.activeColor,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: activeColor,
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
          Switch(
            value: value,
            onChanged: onChanged,
            trackColor: WidgetStateProperty.all(AppColors.white),
            thumbColor: WidgetStateProperty.all(AppColors.black),
          ),
        ],
      ),
    );
  }
}

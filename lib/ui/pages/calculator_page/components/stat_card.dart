part of '../calculator_page.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color bgColor;

  const StatCard({
    required this.title,
    required this.value,
    required this.bgColor,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20.sp),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4.sp,
            offset: Offset(0, 2.sp),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 8.sp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            title,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
            center: false,
          ),
          SizedBox(height: 8.h),
          AppText(
            value,
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.black,
            center: false,
          ),
        ],
      ),
    );
  }
}

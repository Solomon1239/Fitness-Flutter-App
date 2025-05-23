part of '../add_history_page.dart';

class Header extends StatelessWidget {
  final VoidCallback onBack;
  const Header({required this.onBack, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Row(
        children: [
          CustomBounceEffect(
            onTap: onBack,
            child: AppSvg(
              icon: 'assets/icons/back.svg',
              size: Size(24.sp, 24.sp),
              color: AppColors.white,
            ),
          ),
          SizedBox(width: 12.w),
          AppText(
            'History',
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.white,
            center: false,
          ),
        ],
      ),
    );
  }
}

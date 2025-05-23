part of '../add_history_page.dart';

class SaveButton extends StatelessWidget {
  final VoidCallback onSave;
  const SaveButton({required this.onSave, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomBounceEffect(
        onTap: onSave,
        child: Container(
          width: 200.w,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(32.sp),
          ),
          child: Center(
            child: AppText(
              'Save',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
              center: false,
            ),
          ),
        ),
      ),
    );
  }
}

part of '../add_history_page.dart';

class DescriptionSection extends StatelessWidget {
  final TextEditingController controller;
  const DescriptionSection({required this.controller, Key? key})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.sp),
        child: Container(
          height: 200.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.green, AppColors.purple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 0,
                bottom: 0,
                left: 0,
                right: -150.sp,
                child: Image.asset(
                  'assets/images/food.png',
                  fit: BoxFit.contain,
                ),
              ),
              Positioned(
                left: 16.sp,
                top: 12.sp,
                bottom: 12.sp,
                right: 100.sp,
                child: TextField(
                  controller: controller,
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  style: TextStyle(color: AppColors.black),
                  decoration: InputDecoration(
                    hintText: 'Enter description',
                    hintStyle: TextStyle(color: AppColors.black),
                    border: InputBorder.none,
                    isCollapsed: true,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

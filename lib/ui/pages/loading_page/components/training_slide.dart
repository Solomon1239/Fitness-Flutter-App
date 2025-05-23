part of '../loading_page.dart';

class TrainingSlide extends StatelessWidget {
  final PageController controller;
  final LinearGradient darkGradient;
  final LinearGradient mainGradient;
  final double buttonHeight;
  final double horizontalPadding;
  final double bottomOffset;

  const TrainingSlide({
    required this.controller,
    required this.mainGradient,
    required this.darkGradient,
    required this.buttonHeight,
    required this.horizontalPadding,
    required this.bottomOffset,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: darkGradient),
      child: Stack(
        children: [
          Positioned(
            top: 100.h,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/phone.png',
              height: 400.h,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            top: 520.h,
            left: horizontalPadding,
            right: horizontalPadding,
            child: Text(
              'Popular Exercises with 3D Animation',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          Positioned(
            top: 620.h,
            left: horizontalPadding,
            right: horizontalPadding,
            child: Text(
              'Follow the interactive character and train the right way!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
          Positioned(
            bottom: bottomOffset,
            left: horizontalPadding,
            right: horizontalPadding,
            child: CustomBounceEffect(
              onTap:
                  () => controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  ),
              child: Container(
                height: buttonHeight,
                decoration: BoxDecoration(
                  gradient: mainGradient,
                  borderRadius: BorderRadius.circular(16.sp),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Continue',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

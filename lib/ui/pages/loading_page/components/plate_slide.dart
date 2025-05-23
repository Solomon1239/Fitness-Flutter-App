part of '../loading_page.dart';

class PlateSlide extends StatelessWidget {
  final LinearGradient darkGradient;
  final LinearGradient mainGradient;
  final double buttonHeight;
  final double horizontalPadding;
  final double bottomOffset;

  const PlateSlide({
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
            top: 150.h,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/plate.png',
              height: 400.h,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            top: 520.h,
            left: horizontalPadding,
            right: horizontalPadding,
            child: Text(
              'Track Meals and Workouts',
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
              'Log your food and workouts — count calories smartly.',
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
              onTap: () => AppRoutes.goToHome(offAll: true),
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

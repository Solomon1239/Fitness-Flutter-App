part of '../loading_page.dart';

class IntroSlide extends StatelessWidget {
  final PageController controller;
  final LinearGradient mainGradient;
  final LinearGradient darkGradient;
  final double buttonHeight;
  final double horizontalPadding;
  final double bottomOffset;

  const IntroSlide({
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
      decoration: BoxDecoration(gradient: mainGradient),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                top: 64.h,
                bottom: 130.h,
                left: horizontalPadding,
                right: horizontalPadding,
              ),
              decoration: BoxDecoration(
                gradient: darkGradient,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.sp),
                  topRight: Radius.circular(30.sp),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'MetaCalories',
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: -20.h,
            left: -260.sp,
            child: Image.asset(
              'assets/images/runner.png',
              width: MediaQuery.of(context).size.width * 2.2,
              fit: BoxFit.fill,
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
                decoration: BoxDecoration(
                  gradient: mainGradient,
                  borderRadius: BorderRadius.circular(16.sp),
                ),
                padding: EdgeInsets.all(2.sp),
                child: Container(
                  height: buttonHeight,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.black,
                    borderRadius: BorderRadius.circular(14.sp),
                  ),
                  child: ShaderMask(
                    shaderCallback: mainGradient.createShader,
                    blendMode: BlendMode.srcIn,
                    child: const Text(
                      'Start',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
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

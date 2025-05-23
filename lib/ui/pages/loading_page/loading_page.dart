import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ads_app_fitness_model/routes.dart';
import 'package:ads_app_fitness_model/ui/style.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/custom_bounce_effect.dart';

part 'components/intro_slide.dart';
part 'components/training_slide.dart';
part 'components/plate_slide.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({Key? key}) : super(key: key);

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  final PageController _pageCtrl = PageController();
  final double _buttonHeight = 50.h;
  final double _horizontalPadding = 24.w;
  final double _bottomOffset = 32.h;

  LinearGradient get _mainGradient =>
      const LinearGradient(colors: [AppColors.green, AppColors.purple]);

  LinearGradient get _darkGradient => const LinearGradient(
    colors: [AppColors.gray, AppColors.black],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageCtrl,
        physics: const BouncingScrollPhysics(),
        children: [
          IntroSlide(
            controller: _pageCtrl,
            mainGradient: _mainGradient,
            darkGradient: _darkGradient,
            buttonHeight: _buttonHeight,
            horizontalPadding: _horizontalPadding,
            bottomOffset: _bottomOffset,
          ),
          TrainingSlide(
            controller: _pageCtrl,
            mainGradient: _mainGradient,
            darkGradient: _darkGradient,
            buttonHeight: _buttonHeight,
            horizontalPadding: _horizontalPadding,
            bottomOffset: _bottomOffset,
          ),
          PlateSlide(
            mainGradient: _mainGradient,
            darkGradient: _darkGradient,
            buttonHeight: _buttonHeight,
            horizontalPadding: _horizontalPadding,
            bottomOffset: _bottomOffset,
          ),
        ],
      ),
    );
  }
}

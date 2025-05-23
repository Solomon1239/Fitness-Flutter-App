import 'package:get/get.dart';

class HomeController extends GetxController {
  final assets = [
    'assets/images/calculator.png',
    'assets/images/timer.png',
    'assets/images/exercises.png',
    'assets/images/achievements.png',
  ];

  final _currentIndex = 0.obs;

  int get currentIndex => _currentIndex.value;

  void changePage(int index) {
    _currentIndex.value = index;
  }
}

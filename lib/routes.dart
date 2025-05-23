import 'package:ads_app_fitness_model/bindings/calculator_binding.dart';
import 'package:ads_app_fitness_model/ui/pages/achievements_page/achievements_page.dart';
import 'package:ads_app_fitness_model/data/models/exercise_model.dart';
import 'package:ads_app_fitness_model/ui/pages/exercise_detail_page/exercise_detail_page.dart';
import 'package:ads_app_fitness_model/ui/pages/exercises_page/exercises_page.dart';
import 'package:ads_app_fitness_model/bindings/timer_binding.dart';
import 'package:ads_app_fitness_model/ui/pages/timer_page/timer_page.dart';
import 'package:ads_app_fitness_model/bindings/home_binding.dart';
import 'package:ads_app_fitness_model/ui/pages/add_history_page/add_history_page.dart';
import 'package:ads_app_fitness_model/ui/pages/calculator_page/calculator_page.dart';
import 'package:get/get.dart';
import 'package:ads_app_fitness_model/ui/pages/home_page/home_page.dart';
import 'package:ads_app_fitness_model/controllers/page_controllers/loading_controller.dart';
import 'package:ads_app_fitness_model/ui/pages/loading_page/loading_page.dart';

class AppRoutes {
  static final pages = [
    // plop_page_place - don`t delete this line
    GetPage(name: '/achievements', page: AchievementsPage.new),
    GetPage<ExerciseDetailPage>(
      name: '/exercise-detail',
      page: () {
        final ex = Get.arguments as ExerciseModel;
        return ExerciseDetailPage(exercise: ex);
      },
    ),

    GetPage(name: '/exercises', page: ExercisesPage.new),
    GetPage(name: '/timer', page: TimerPage.new, binding: TimerBinding()),
    GetPage(name: '/add-history', page: AddHistoryPage.new),
    GetPage(
      name: '/calculator',
      page: CalculatorPage.new,
      binding: CalculatorBinding(),
    ),
    GetPage(name: '/home', page: HomePage.new, binding: HomeBinding()),
    GetPage(
      name: '/loading',
      page: LoadingPage.new,
      binding: BindingsBuilder.put(LoadingController.new),
    ),
  ];

  static void _navigate(
    String routeName,
    bool offOne,
    bool offAll, {
    dynamic arguments,
  }) {
    if (offAll) {
      Get.offAllNamed(routeName, arguments: arguments);
    } else if (offOne) {
      Get.offAndToNamed(routeName, arguments: arguments);
    } else {
      Get.toNamed(routeName, arguments: arguments);
    }
  }

  static void goBack<T>({T? result}) {
    Get.back(result: result);
  }

  static Future<dynamic>? goBackUntil<T>({
    T? result,
    required String routeName,
    String? safeRouteName,
  }) {
    Get.focusScope?.unfocus();
    Get.until((route) => Get.routing.route?.settings.name == routeName);
  }

  // plop_method_place - don`t delete this line

  static void goToAchievements({bool offOne = false, offAll = false}) =>
    _navigate('/achievements', offOne, offAll);

  static void goToExerciseDetail(
    ExerciseModel exercise, {
    bool offOne = false,
    bool offAll = false,
  }) => _navigate('/exercise-detail', offOne, offAll, arguments: exercise);

  static void goToExercises({bool offOne = false, offAll = false}) =>
      _navigate('/exercises', offOne, offAll);

  static void goToTimer({bool offOne = false, offAll = false}) =>
      _navigate('/timer', offOne, offAll);

  static void goToAddHistory({bool offOne = false, offAll = false}) =>
      _navigate('/add-history', offOne, offAll);

  static void goToCalculator({bool offOne = false, offAll = false}) =>
      _navigate('/calculator', offOne, offAll);

  static void goToHome({bool offOne = false, offAll = false}) =>
      _navigate('/home', offOne, offAll);
  static void goToLoading({bool offOne = false, offAll = false}) =>
      _navigate('/loading', offOne, offAll);
}

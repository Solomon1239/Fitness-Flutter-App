import 'package:get/get.dart';
import 'package:ads_app_fitness_model/controllers/page_controllers/exercises_controller.dart';

class ExercisesBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<ExercisesController>(ExercisesController());
  }
}
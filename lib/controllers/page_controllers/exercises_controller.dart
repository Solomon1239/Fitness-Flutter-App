import 'package:get/get.dart';
import 'package:ads_app_fitness_model/data/models/exercise_model.dart';

class ExercisesController extends GetxController {
  final RxList<ExerciseModel> exercises = defaultExercises.obs;
  final RxList<ExerciseModel> dances = defaultDances.obs;
  final RxBool isDance = false.obs;

  List<ExerciseModel> get currentList => isDance.value ? dances : exercises;

  void toggleMode(bool dance) => isDance.value = dance;
}

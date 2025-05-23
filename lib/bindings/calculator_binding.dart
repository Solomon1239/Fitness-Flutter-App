import 'package:get/get.dart';
import 'package:ads_app_fitness_model/controllers/page_controllers/calculator_controller.dart';

class CalculatorBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<CalculatorController>(CalculatorController());
  }
}
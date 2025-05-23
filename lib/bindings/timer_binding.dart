import 'package:get/get.dart';
import 'package:ads_app_fitness_model/controllers/page_controllers/timer_controller.dart';

class TimerBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<TimerController>(TimerController());
  }
}
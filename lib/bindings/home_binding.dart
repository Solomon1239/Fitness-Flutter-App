import 'package:get/get.dart';
import 'package:ads_app_fitness_model/controllers/page_controllers/home_controller.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<HomeController>(HomeController());
  }
}
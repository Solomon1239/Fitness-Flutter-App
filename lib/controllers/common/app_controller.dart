import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:ads_app_fitness_model/data/models/about_me_model.dart';

class AppController extends GetxController {
  final aboutMe = AboutMeModel();
  final _box = GetStorage();
  final _secureStorage = FlutterSecureStorage();

  @override
  Future<void> onInit() async {
    await aboutMe.revive();
    super.onInit();
  }

  void setToken(String token) {
    aboutMe.setToken(token);
  }

  Future<void> logout() async {
    await aboutMe.clear();
    await _box.erase();
    await _secureStorage.deleteAll();
  }
}

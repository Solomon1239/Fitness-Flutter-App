import 'package:enum_to_string/enum_to_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jiffy/jiffy.dart';
import 'package:ads_app_fitness_model/enums.dart';
import 'package:ads_app_fitness_model/i18n.dart';

class LanguageController extends GetxController {
  final _boxStorageKey = 'language';
  final _box = GetStorage();
  LangCode _language = LangCode.en;

  LangCode get language => _language;
  Locale get locale => Locale(_language.convertToString());

  @override
  void onInit() {
    super.onInit();
    _updateLangFromSystem();
    _updateLangFromStorage();
    _updateJiffyLang();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> changeLanguage(LangCode newLang) async {
    _language = newLang;
    _updateJiffyLang();
    Get.updateLocale(locale);
    await _box.write(_boxStorageKey, _language.convertToString());
  }

  void _updateJiffyLang() {
    Jiffy.setLocale(_language.convertToString());
  }

  void _updateLangFromSystem() {
    final i18n = I18n();
    final deviceLangCode = Get.deviceLocale?.languageCode;
    if (deviceLangCode != null && i18n.keys.keys.toList().contains(deviceLangCode)) {
      _language = EnumToString.fromString(LangCode.values, deviceLangCode)!;
    }
  }

  void _updateLangFromStorage() {
    final langStr = _box.read<String>(_boxStorageKey);
    if (langStr != null) {
      final langEnum = EnumToString.fromString(LangCode.values, langStr);
      if (langEnum != null) {
        _language = langEnum;
      }
    }
  }
}

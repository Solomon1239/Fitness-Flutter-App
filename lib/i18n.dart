import 'package:ads_app_fitness_model/locale/en.dart';
import 'package:ads_app_fitness_model/locale/es.dart';
import 'package:ads_app_fitness_model/locale/fr.dart';
import 'package:ads_app_fitness_model/locale/it.dart';
import 'package:ads_app_fitness_model/locale/de.dart';
import 'package:get/get.dart';

class I18n extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en': enLocaleData,
        'de': deLocaleData,
        'es': esLocaleData,
        'fr': frLocaleData,
        'it': itLocaleData,
      };
}

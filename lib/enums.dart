import 'package:enum_to_string/enum_to_string.dart';

enum LangCode { en, de, es, fr, it }

extension LangCodeExt on LangCode {
  String getName() {
    switch (this) {
      case LangCode.en:
        return 'English';
      case LangCode.de:
        return 'German';
      case LangCode.es:
        return 'Spanish';
      case LangCode.fr:
        return 'French';
      case LangCode.it:
        return 'Italian';
    }
  }

  String convertToString() {
    return EnumToString.convertToString(this);
  }
}

enum StorageKeys { isMusicAvalible, achievements }

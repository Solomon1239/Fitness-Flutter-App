import 'package:enum_to_string/enum_to_string.dart';
import 'package:ads_app_fitness_model/enums.dart';

class UserModel {
  late int id;
  String? photo;
  String? name;
  late String phone;
  late bool isRegistrationCompleted;
  late LangCode language;

  UserModel.fromMap(Map<String, dynamic> map) {
    assert(map['id'] is int);
    assert(map['phone'] is String);

    id = map['id'];
    photo = map['photo'];
    name = map['name'];
    phone = map['phone'];
    isRegistrationCompleted = map['isRegistrationCompleted'];
    language = EnumToString.fromString(LangCode.values, map['language'] as String) ?? LangCode.en;
  }

  @override
  String toString() {
    return '''
UserModel{
  id: $id,
  photo: $photo,
  name: $name,
  phone: $phone,
  isRegistrationCompleted: $isRegistrationCompleted,
  language: $language,
}''';
  }
}

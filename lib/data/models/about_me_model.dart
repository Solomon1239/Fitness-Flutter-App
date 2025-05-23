import 'package:ads_app_fitness_model/data/models/user_model.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class AboutMeModel {
  final _boxStorageKey = 'logged'; // needed for cleaning after deleting the application
  final _secureStorageKey = 'token';
  final _box = GetStorage();
  final _secureStorage = FlutterSecureStorage();
  String _token = '';
  Map? _decodedToken;
  UserModel? _profile;

  String get token => _token;
  bool get isLogged => _token.isNotEmpty;

  int? get id => _decodedToken != null ? _decodedToken!['id'] : null;
  UserModel? get profile => _profile;

  void setToken(String? value) {
    if (value != null) {
      _token = value;
      _decodedToken = JwtDecoder.decode(value);
      _box.write(_boxStorageKey, true);
      _secureStorage.write(key: _secureStorageKey, value: token);
      assert(_decodedToken?['id'] != null);
    }
  }

  void setProfile(UserModel value) {
    assert(isLogged);
    _profile = value;
  }

  Future<void> revive() async {
    final logged = _box.read<bool>(_boxStorageKey);
    if (logged ?? false) {
      final token = await _secureStorage.read(key: _secureStorageKey);
      setToken(token);
    } else {
      await clear();
    }
  }

  Future<void> clear() async {
    _token = '';
    _decodedToken = null;
    _profile = null;
    await _box.remove(_boxStorageKey);
    await _secureStorage.delete(key: _secureStorageKey);
  }

  @override
  String toString() {
    return '''
AboutMeModel{
  id: $id,
  token: $token,
  isLogged: $isLogged,
  profile: $profile,
}''';
  }
}

import 'dart:convert';

import 'package:get_storage/get_storage.dart';

class GetStorageRepository<T> {
  final _box = GetStorage();

  Future<void> writeSingleElement({required String storageKey, required T element}) async {
    try {
      await _box.write(storageKey, T is bool ? element : jsonEncode(element));
    } catch (e) {
      throw Exception('Failed to write single element: $e');
    }
  }

  Future<void> writeList({required String storageKey, required List<T> elements}) async {
    try {
      await _box.write(storageKey, elements.map((element) => jsonEncode(element)).toList());
    } catch (e) {
      throw Exception('Failed to write list: $e');
    }
  }

  Future<T?> readSingleElement<T>({required String storageKey, T Function(Map<String, dynamic>)? fromJson}) async {
    try {
      final res = _box.read(storageKey);

      if (res != null) {
        if (T == bool && res is String) {
          if (res.toLowerCase() == 'true') return true as T;
          if (res.toLowerCase() == 'false') return false as T;
        }
        if (T == int && res is String) {
          return int.parse(res) as T;
        }
        if (T == String && res is String) {
          return res as T;
        }

        if (res is T) {
          return res;
        } else if (fromJson != null && res is String) {
          return fromJson(jsonDecode(res));
        }
      }
      return null;
    } catch (e) {
      throw Exception('Failed to read single element: $e');
    }
  }

  Future<List<T>> readList({required String storageKey, required T Function(Map<String, dynamic>) fromJson}) async {
    try {
      final res = _box.read(storageKey);
      if (res != null) {
        return (res as List).map((e) => fromJson(jsonDecode(e))).toList();
      }
      return [];
    } catch (e) {
      throw Exception('Failed to read list: $e');
    }
  }
}

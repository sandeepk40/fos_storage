import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:get_storage/get_storage.dart";

import "../storage_manager.dart";

class SecureStorage implements Storage {
  final FlutterSecureStorage secureStorage = FlutterSecureStorage();

  SecureStorage();

  @override
  void clear() {
    secureStorage.deleteAll();
  }

  @override
  void deleteItem({required String key}) {
    secureStorage.delete(key: key);
  }

  @override
  Future<Map<String, String>?> getAllItem() async {
    return secureStorage.readAll();
  }

  @override
  Future<dynamic> getItem({required String key}) async {
    return secureStorage.read(key: key);
  }

  @override
  Future<void> setItem({required String key, required dynamic value}) async {
    await secureStorage.write(key: key, value: value);
  }

  @override
  Future<dynamic> getLocalItem({required String key}) async {
    return secureStorage.read(key: key);
  }

  @override
  String? getItemFromGetStorage({required String key}) {
    final box = GetStorage();
    return box.read(key);
  }

  @override
  void setItemFromGetStorage({required String key, required value}) {
    final box = GetStorage();
    box.write(key, value);
  }
}

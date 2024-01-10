import "package:hive/hive.dart";
import "package:hive_flutter/hive_flutter.dart";

import "../storage_manager.dart";

class LocalStorage implements Storage {
  Box? box;

  LocalStorage(String boxName) {
    box = Hive.box(boxName);
  }

  @override
  Future<void> setItem({required String key, required dynamic value}) async {
    await box?.put(key, value);
  }

  @override
  void clear() {
    box?.flush();
    box?.clear();
  }

  @override
  void deleteItem({required String key}) {
    box?.delete(key);
  }

  @override
  Future<Map<String, String>?> getAllItem() {
    return Future.value(box?.toMap() as Map<String, String>);
  }

  @override
  Future<dynamic> getItem({required String key}) async {
    return await box?.get(key);
  }

  //TODO need to implement this method based on the contract of APIGEE
  @override
  Future<bool> getIsLogin() async {
    return false;
  }
}

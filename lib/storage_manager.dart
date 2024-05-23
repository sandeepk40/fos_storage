import "package:flutter/cupertino.dart";
import "package:hive_flutter/hive_flutter.dart";

import "src/storage_factory.dart";

abstract class Storage {
  static Storage localManager =
      StorageFactory.getStorage(isSecure: false, boxName: "mm-fsl_local");
  static Storage secureManager = StorageFactory.getStorage(isSecure: true);

  Future<void> setItem({required String key, required dynamic value});

  Future<dynamic> getItem({required String key});

  Future<Map<String, dynamic>?> getAllItem();

  void deleteItem({required String key});

  void clear();
}

Future<void> initHive() {
  return Hive.initFlutter();
}

Future<void> createBox(String boxName) {
  return Hive.openBox(boxName);
}

@visibleForTesting
void initHiveUsingPath(String path) {
  return Hive.init(path);
}

Future<void> closeBox(String boxName) async {
  if (await Hive.boxExists(boxName)) {
    return Hive.deleteBoxFromDisk(boxName);
  }
}

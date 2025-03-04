import "package:flutter/cupertino.dart";
import "package:get_storage/get_storage.dart" as get_storage;
import "package:hive_flutter/hive_flutter.dart";
import "package:path/path.dart" as path_helper;
import "package:path_provider/path_provider.dart";

import "src/storage_factory.dart";

abstract class Storage {
  static Storage localManager =
      StorageFactory.getStorage(isSecure: false, boxName: "mm-fsl_local");
  static Storage secureManager = StorageFactory.getStorage(isSecure: true);
  static const String applicationID = "applicationID";
  static const String panDob = "panDob";
  Future<void> setItem({required String key, required dynamic value});
  void setItemForGetStoagre({required String key, required dynamic value});

  Future<dynamic> getItem({required String key});
  String? getItemFormGetStorage({required String key});

  dynamic getLocalItem({required String key});

  Future<Map<String, dynamic>?> getAllItem();

  void deleteItem({required String key});

  void clear();
}

Future<void> initHive([String? subDir]) async {
  // NOTE: need to comments because it using WidgetsFlutterBinding, that will not workable for isolates.
  // return Hive.initFlutter();
  var appDir = await getApplicationDocumentsDirectory();
  return Hive.init(path_helper.join(appDir.path, subDir));
}

Future<void> initGetStorage() async {
  await get_storage.GetStorage.init();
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

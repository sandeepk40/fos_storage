import "local_storage.dart";
import "secure_storage.dart";
import "../storage_manager.dart";

class StorageFactory {
  static Storage getStorage({
    required bool isSecure,
    String? boxName,
  }) {
    if (isSecure) {
      return SecureStorage();
    } else {
      return LocalStorage(boxName!);
    }
  }
}

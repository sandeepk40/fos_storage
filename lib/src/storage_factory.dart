import "../storage_manager.dart";
import "local_storage.dart";
import "secure_storage.dart";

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

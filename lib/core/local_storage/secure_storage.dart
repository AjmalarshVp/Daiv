import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// This provides encrypted shared preference to store {key:value}.
class SecureStorage extends FlutterSecureStorage {
  SecureStorage()
      : super(
            aOptions: const AndroidOptions(encryptedSharedPreferences: true),
            iOptions: const IOSOptions());
}

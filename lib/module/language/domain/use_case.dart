import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/utils/constants/enums.dart';

class LanguageUseCase {
  Future<String> checkIfThereAnyLocale() async {
    return await SecureStorage()
            .read(key: SecureStorageEnum.selectedLocale.name) ??
        'en_US';
  }

  static String getLanguage(String locale) {
    switch (locale) {
      case 'en':
      case 'en_US':
        return 'English';
      case 'hi':
      case 'hi_IN':
        return 'Hindi';
      case 'kn':
      case 'kn_IN':
        return 'Kannada';
      default:
        return 'English';
    }
  }
}

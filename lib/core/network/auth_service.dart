import 'package:daiv/common_import.dart';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:go_router/go_router.dart';

import '../../utils/constants/routes_name.dart';

// class AuthService {
//   static Future<bool> isLoggedIn() async {
//     String? token =
//         await SecureStorage().read(key: SecureStorageEnum.token.name);
//     return token != null && token.isNotEmpty;
//   }
// }
class AuthService {
  static bool isLoggedIn = false;

  static Future<void> initialize() async {
    String? token = await SecureStorage().read(key: SecureStorageEnum.token.name);
    isLoggedIn = token != null && token.isNotEmpty;
  }

  static void setLoginStatus(bool status) {
    isLoggedIn = status;
  }
}


import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/utils/constants/api_end_points.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'model/fcm_model.dart';

class FcmToken {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  final NetworkService _networkService = NetworkService();

  Future<void> sendFcm() async {
    final SecureStorage prefs = SecureStorage();
    var token = await messaging.getToken();
    await prefs.write(key: SecureStorageEnum.fcmToken.name, value: token);

    FcmTokenModel fcmTokenModel = FcmTokenModel(
      tokenId: token ?? "",
      deviceId: "a1b2c3d4e5f67890",
      deviceType: "ANDROID",
    );
    await _networkService.post(
      endpoint: ApiEndPoints.addFCMToken,
      data: fcmTokenModel.toJson(),
    );
  }
}
